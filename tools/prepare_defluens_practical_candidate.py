"""Stage the scoped Defluens 1.1 bridge, lexicon and WordBench conformance inputs."""

import argparse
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


def _bridge(base):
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
    return base


def prepare(*, output, catalog, review, languages):
    if review["status"] != "qualified_assisted" or len(review["cases"]) != 300:
        raise ValueError("Expected the 300-case practical WordBench evidence")
    language_rows = {catalog["languages"][code]["bcp47"]: code for code in catalog["recommended_campaign"]}
    if language_rows != {locale: row[0] for locale, row in PRACTICAL_LANGUAGES.items()}:
        raise ValueError("WordBench's practical scope differs from the installed SemantiK catalog")
    planned = {}
    for language in languages:
        code = language_rows[language]
        module = f"DefluensPractical{code}.gf"
        if not (ROOT / "profiles/defluens-practical-1" / module).is_file():
            raise FileNotFoundError(f"Practical GF concrete unavailable: {module}")
        cases = {case["scenario"]: case for case in review["cases"] if case["language"] == code}
        if cases.keys() != PROBES.keys() or any(case["linguistic_status"] != "reviewed_by_ai" for case in cases.values()):
            raise ValueError(f"Incomplete reviewed reference for {language}")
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
        bridge = _bridge(_read(base / "bridge.fr.json"))
        _write(destination / f"bridge.{language}.json", bridge)
        _write(destination / f"lexicon.{language}.json", _lexicon(_read(base / "lexicon.fr.json"), language, runtime_id))
        profile = _read(base / "profile.fr.json")
        profile.update(profile_id=runtime_id.removesuffix("-1"), test_suite_ref=suite_id,
                       required_operations=list(bridge["operations"]),
                       notes="Practical candidate with the 15 WordBench intentions. No production activation.")
        _write(destination / f"profile.{language}.json", profile)
        requests = []
        for intent, case in cases.items():
            request = make_request(language=language, locale=language, intent=intent,
                                   source_refs=[f"wordbench:{case['run_id']}:{intent}"])
            # The GF text unlexer capitalizes the first word. The scoped bridge
            # supplies utterance text; the presentation layer owns terminal marks.
            expected = case["reader_sentence"].rstrip(".!?")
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
    args = parser.parse_args()
    prepare(output=args.output, catalog=_read(args.catalog), review=_read(args.review), languages=args.languages)


if __name__ == "__main__":
    main()
