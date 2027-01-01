"""Stage the scoped Defluens 1.1 bridge, lexicon and WordBench conformance inputs."""

import argparse
import hashlib
import json
from pathlib import Path
import shutil
import sys


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from semantik_architect.conformance.defluens_practical import PRACTICAL_LANGUAGES, PROBES, make_request
from semantik_architect.domain.language.operations import PRACTICAL_OPERATIONS


# Preflight routes these relations through the same generic lexical planner as Core 1.
RELATIONS = {
    "temporal-event": ("clause.intransitive_event", ("agent", "predicate", "anchor")),
    "counted-action": ("clause.transitive_event", ("agent", "predicate", "patient")),
    **{name: (operation.operation_id, operation.semantic_roles)
       for name, operation in zip(("real-condition", "attributed-proposition", "conditional-action"),
                                  PRACTICAL_OPERATIONS, strict=True)},
}

LEXEMES = {
    "subject-device": ("Device_Subject", "NP"), "subject-you": ("You_Subject", "NP"),
    "attribute-tired": ("Tired_Quality", "AP"), "event-arrive": ("Arrive_Event", "V"),
    "event-return": ("Return_Event", "V"), "event-rest": ("Rest_Event", "V"),
    "event-function": ("Function_Event", "V"), "event-wait": ("Wait_Event", "V"),
    "location-in_house": ("InHouse_Place", "Adv"), "anchor-meeting": ("Meeting_Anchor", "NP"),
    "report-say": ("Say_Report", "VS"), "countable-book": ("Book_Noun", "N"),
}


def _read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def _write(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


# The original practical concretes also implement the broader Core vocabulary.
# Only the new concretes are limited to the practical probes.
HISTORICAL_PILOTS = frozenset(("moe", "atj", "crj"))
STANDALONE_LOCALES = HISTORICAL_PILOTS | frozenset(('abe', 'alq', 'iku', 'mic', 'moh', 'nsk', 'hur', 'pqm'))
PROBE_ONLY = frozenset("la sco pl is lv bg ar eu hi mt ne pa-arab ur zh-hans ja ko ms fa th tr".split()) | STANDALONE_LOCALES


def _bridge(base, *, probe_only=False):
    base["contract_version"] = "1.1"
    feature_values = base["feature_values"]
    feature_values.update({
        "qualifier.time_relation": {"after": "After_Relation"},
        "qualifier.modal": {"possible": "Possible_Modal", "obligatory": "Obligatory_Modal"},
        "qualifier.quantity": {"1": "One_Count", "2": "Two_Count", "3": "Three_Count"},
        "qualifier.antecedent_polarity": feature_values["polarity"],
        "qualifier.embedded_polarity": feature_values["polarity"],
        "qualifier.embedded_tense": feature_values["qualifier.tense"],
    })
    operations = base["operations"]
    presentation = operations["clause.intransitive_event"]["variants"][0]["consumes_features"]

    def variant(fun, arguments, *, when=None):
        slots = arguments.split()
        return {"requires": slots, "expression": " ".join((fun, *(f"{{{slot}}}" for slot in slots))),
                "consumes_features": [*presentation, *(when or {})], **({"when": when} if when else {})}

    operations["clause.intransitive_event"]["variants"].extend((
        variant("RealizeCompletedEvent", "agent predicate feature.polarity",
                when={"qualifier.tense": "past", "qualifier.aspect": "completed"}),
        variant("RealizeTemporalEvent", "agent predicate feature.qualifier.time_relation anchor "
                "feature.polarity feature.qualifier.tense"),
        variant("RealizeModalEvent", "agent predicate feature.qualifier.modal feature.polarity feature.qualifier.tense"),
    ))
    operations["clause.transitive_event"]["variants"].append(
        variant("RealizeCountedAction", "agent predicate patient feature.qualifier.quantity "
                "feature.polarity feature.qualifier.tense"))
    operations.update({
        "clause.real_condition": {"variants": [
            variant("RealizeCondition", "antecedent_agent antecedent_predicate feature.qualifier.antecedent_polarity "
                    "consequent_agent consequent_predicate feature.polarity feature.qualifier.tense")
        ]},
        "clause.attributed_proposition": {"variants": [
            variant("RealizeAttribution", "speaker report_predicate embedded_entity embedded_attribute "
                    "feature.qualifier.embedded_polarity feature.qualifier.embedded_tense "
                    "feature.polarity feature.qualifier.tense")
        ]},
        "directive.conditional_action": {"variants": [
            variant("RealizeConditionalDirective", "predicate antecedent_agent antecedent_predicate "
                    "feature.polarity feature.qualifier.antecedent_polarity")
        ]},
    })
    if probe_only:
        del operations["clause.copular_classification"]
        # A counted action uses a CountN and explicit quantity, not a Core object.
        operations["clause.transitive_event"]["variants"] = [
            variant for variant in operations["clause.transitive_event"]["variants"]
            if "feature.qualifier.quantity" in variant["requires"]
        ]
    return base


def _lexicon(base, language, runtime_id):
    base.update(lexicon_id=f"{runtime_id}-candidate", source_ref="defluens:practical-wordbench")
    entries = base["entries"]
    for entry in entries:
        entry["language"] = language
        if entry["semantic_ref"] == "defluens:directive-wait":
            entry["lexical_ref"] = "Wait_Practical_Command"
    for relation, (operation, roles) in RELATIONS.items():
        mapping = {role: f"role:{role}" for role in roles}
        entries.append({"semantic_ref": f"defluens:relation-{relation}", "language": language,
                        "lexical_ref": f"relation-{relation}", "binding_kind": "literal",
                        "properties": {"preferred_operation": operation, "independent_statement": True,
                                       "role_map": mapping, "slot_map": mapping}})
    for key, (expression, category) in LEXEMES.items():
        entries.append({"semantic_ref": f"defluens:{key}", "language": language, "binding_kind": "gf_expr",
                        "lexical_ref": expression, "category": category})
    if language in PROBE_ONLY:
        symbols = {symbol for probe in PROBES.values() for symbol in probe.roles.values()}
        symbols.update(f"relation-{probe.relation}" for probe in PROBES.values())
        base["entries"] = [entry for entry in entries
                           if entry["semantic_ref"].removeprefix("defluens:") in symbols]
    return base


def _pilot_cases(catalog, review):
    cases = review["cases"]
    codes = {case["language"] for case in cases}
    locales = {locale: row[0] for locale, row in PRACTICAL_LANGUAGES.items()
               if locale in STANDALONE_LOCALES and row[0] in codes}
    if not locales or set(locales.values()) != codes:
        raise ValueError("Expected standalone practical pilot languages")
    for locale, code in locales.items():
        item = catalog["languages"][code]
        if (item["bcp47"].lower() != locale or item.get("source_kind") != "standalone_practical"):
            raise ValueError(f"Invalid standalone pilot identity: {locale}")
    expected = {(code, intent) for code in locales.values() for intent in PROBES}
    if (review.get("schema_id") != "defluens.practical-pilot-review/1.0"
            or review.get("status") != "provisional"
            or review.get("human_approved") is not False or review.get("canonical_gold_approved") is not False
            or len(cases) != len(expected)
            or {(case["language"], case["scenario"]) for case in cases} != expected
            or any(case.get("technical_status") != "candidate_for_review"
                   or case.get("sources_lock") != "matching" or case.get("linguistic_status") != "provisional"
                   or not case.get("candidate") or case.get("reader_sentence") != case["candidate"]
                   or not case.get("run_id") or not case.get("evidence") for case in cases)):
        raise ValueError(f"Expected {len(expected)} documented private pilot candidates")
    return locales, cases


def prepare(*, output, catalog, review, languages, pilots=False, allow_provisional=False):
    if pilots:
        language_rows, reviewed = _pilot_cases(catalog, review)
    else:
        language_rows = {catalog["languages"][code]["bcp47"].lower(): code for code in catalog["recommended_campaign"]}
        official = {locale: row[0] for locale, row in PRACTICAL_LANGUAGES.items()}
        historical = {locale: code for locale, code in official.items() if locale not in PROBE_ONLY}
        previous = {locale: code for locale, code in official.items() if locale not in STANDALONE_LOCALES}
        former = {locale: code for locale, code in official.items()
                  if locale not in STANDALONE_LOCALES - HISTORICAL_PILOTS}
        if language_rows not in (official, former, previous, historical) or len(language_rows) != len(catalog["recommended_campaign"]):
            raise ValueError("WordBench's practical scope differs from the installed SemantiK catalog")
        size = len(language_rows)
        reviewed = review["cases"]
        expected = {(code, intent) for code in language_rows.values() for intent in PROBES}
        provisional = allow_provisional and language_rows in (official, former) and review["status"] == "needs_review"
        if (review.get("schema_id") != f"defluens.practical-qualification{size}/1.0"
                or (not provisional and review["status"] != "qualified_assisted")
                or len(reviewed) != len(expected)
                or {(case["language"], case["scenario"]) for case in reviewed} != expected
                or any(case.get("technical_status") != "candidate_for_review"
                       or case.get("sources_lock") != "matching"
                       or not case.get("candidate")
                       or not case.get("reference") or not case.get("notes")
                       or (case["linguistic_status"] != "reviewed_by_ai"
                           and not (provisional and case["language"].lower() in STANDALONE_LOCALES
                                    and case["linguistic_status"] == "blocked"
                                    and case["blocking_reasons"] == ["linguistic_review_blocked"]
                                    and case["reader_sentence"] is None))
                       for case in reviewed)):
            raise ValueError(f"Expected the {len(expected)} documented practical WordBench cases")
        if provisional and (review.get("human_approved") is not False
                            or review.get("canonical_gold_approved") is not False):
            raise ValueError(f"Expected the {len(expected)} reviewed practical WordBench cases")
    if not languages or len(set(languages)) != len(languages):
        raise ValueError("Select one or more distinct practical locales")
    if not set(languages) <= language_rows.keys():
        raise ValueError("Requested locale outside the supplied WordBench campaign")
    planned = {}
    for language in languages:
        code = language_rows[language]
        module = f"DefluensPractical{code}.gf"
        if not (ROOT / "profiles/defluens-practical-1" / module).is_file():
            raise FileNotFoundError(f"Practical GF concrete unavailable: {module}")
        cases = {case["scenario"]: case for case in reviewed if case["language"] == code}
        if pilots or language in STANDALONE_LOCALES:
            gf_source = ROOT / "profiles/defluens-practical-1" / module
            source_hash = hashlib.sha256(gf_source.read_bytes()).hexdigest()
            if any(case.get("source_sha256") != source_hash or
                   case.get("candidate_sha256") != hashlib.sha256(case["candidate"].encode("utf8")).hexdigest()
                   for case in cases.values()):
                raise ValueError(f"Pilot evidence differs from the concrete or its output: {language}")
        planned[language] = (code, module, cases)

    base = ROOT / "profiles/defluens-core-1"
    practical = ROOT / "profiles/defluens-practical-1"
    profile_root = output / "profiles"
    shutil.copytree(base, profile_root / base.name)
    destination = profile_root / practical.name
    destination.mkdir()
    shutil.copy2(practical / "DefluensPractical.gf", destination)
    for language, (_, module, cases) in planned.items():
        shutil.copy2(practical / module, destination)
        runtime_id = f"defluens-practical-{language}-1"
        suite_id = f"suite:{runtime_id}-candidate"
        bridge = _bridge(_read(base / "bridge.fr.json"), probe_only=language in PROBE_ONLY)
        _write(destination / f"bridge.{language}.json", bridge)
        _write(destination / f"lexicon.{language}.json", _lexicon(_read(base / "lexicon.fr.json"), language, runtime_id))
        profile = _read(base / "profile.fr.json")
        profile.update(profile_id=runtime_id.removesuffix("-1"), test_suite_ref=suite_id,
                       required_operations=list(bridge["operations"]),
                       notes=("Provisional standalone pilot, linguistic review required." if pilots or any(c["linguistic_status"] == "blocked" for c in cases.values()) else
                              "Practical candidate with the 15 WordBench intentions. No production activation."))
        _write(destination / f"profile.{language}.json", profile)
        requests = []
        for intent, case in cases.items():
            request = make_request(language=language, locale=language, intent=intent,
                                   source_refs=[f"wordbench:{case['run_id']}:{intent}"])
            # The GF text unlexer capitalizes the first word. The scoped bridge
            # supplies utterance text; the presentation layer owns terminal marks.
            expected = (case["reader_sentence"] or case["candidate"]).rstrip(".!?")
            requests.append({"case_id": intent, "request": request, "expected": {"plain_text": expected}})
        _write(destination / f"conformance.{language}.suite.json", {"schema_version": "1.0", "suite_id": suite_id,
                                                                    "language": language, "capability_profile": runtime_id,
                                                                    "runtime_set_id": runtime_id, "cases": requests})


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--catalog", type=Path, required=True)
    parser.add_argument("--review", type=Path, required=True)
    parser.add_argument("--languages", nargs="+", choices=tuple(PRACTICAL_LANGUAGES), required=True)
    parser.add_argument("--pilots", action="store_true", help="Use a separate provisional standalone pilot review")
    parser.add_argument("--allow-provisional", action="store_true", help="Replay blocked linguistic cases for private diagnostics only")
    args = parser.parse_args()
    prepare(output=args.output, catalog=_read(args.catalog), review=_read(args.review), languages=args.languages, pilots=args.pilots,
            allow_provisional=args.allow_provisional)


if __name__ == "__main__":
    main()
