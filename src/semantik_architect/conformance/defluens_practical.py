"""Canonical requests for the scoped Defluens practical WordBench probes."""

from dataclasses import dataclass, field
from hashlib import sha256
import json
import re
from typing import Mapping


@dataclass(frozen=True)
class Probe:
    relation: str
    roles: Mapping[str, str]
    features: Mapping[str, str | int] = field(default_factory=dict)
    polarity: str = "positive"
    force: str = "PRESENT"


# Installed projection of the official WordBench practical campaign. The candidate
# preparer checks its locale and GF codes against the owner catalog.
PRACTICAL_LANGUAGES = {
    "en": ("Eng", "English"),
    "fr": ("Fre", "Français"),
    "es": ("Spa", "Español"),
    "de": ("Ger", "Deutsch"),
    "nl": ("Dut", "Nederlands"),
    "sv": ("Swe", "Svenska"),
    "da": ("Dan", "Dansk"),
    "nb": ("Nor", "Norsk bokmål"),
    "nn": ("Nno", "Norsk nynorsk"),
    "fi": ("Fin", "Suomi"),
    "et": ("Est", "Eesti"),
    "af": ("Afr", "Afrikaans"),
    "it": ("Ita", "Italiano"),
    "pt": ("Por", "Português"),
    "hr": ("Hrv", "Hrvatski"),
    "ru": ("Rus", "Русский"),
    "el": ("Gre", "Ελληνικά"),
    "ca": ("Cat", "Català"),
    "ia": ("Ina", "Interlingua"),
    "ro": ("Ron", "Română"),
    "la": ("Lat", "Latina"),
    "sco": ("Sco", "Scots"),
    "pl": ("Pol", "Polski"),
    "is": ("Ice", "Íslenska"),
    "lv": ("Lav", "Latviešu"),
    "bg": ("Bul", "Български"),
    "ar": ("Ara", "العربية"),
    "eu": ("Eus", "Euskara"),
    "hi": ("Hin", "हिन्दी"),
    "mt": ("Mlt", "Malti"),
    "ne": ("Nep", "नेपाली"),
    "pa-arab": ("Pnb", "پنجابی"),
    "ur": ("Urd", "اردو"),
    "zh-hans": ("Chi", "简体中文"),
    "ja": ("Jpn", "日本語"),
    "ko": ("Kor", "한국어"),
    "ms": ("May", "Melayu"),
    "fa": ("Pes", "فارسی"),
    "th": ("Tha", "ไทย"),
    "tr": ("Tur", "Türkçe"),

    "moe": ("Moe", "Innu-aimun"),
    "atj": ("Atj", "Atikamekw"),
    "crj": ("Crj", "Cri de l’Est du Sud"),
    "abe": ("Abe", "Abénaki occidental"),
    "alq": ("Alq", "Algonquin"),
    "iku": ("Iku", "Inuktitut du Nunavik"),
    "mic": ("Mic", "Mi’gmaq"),
    "moh": ("Moh", "Kanien’kéha de Kanehsatà:ke"),
    "nsk": ("Nsk", "Naskapi"),
    "hur": ("Hur", "Wendat"),
    "pqm": ("Pqm", "Wolastoqey"),
}


MIRA = "subject-mira"
DEVICE = "subject-device"
READY = "attribute-ready"
WAIT = "directive-wait"
ARRIVE = "event-arrive"
RETURN = "event-return"

PROBES = {
    "factual-present": Probe("attribute", {"entity": MIRA, "attribute": READY}, {"tense": "present"}),
    "past-event": Probe("event", {"agent": MIRA, "predicate": ARRIVE}, {"tense": "past", "aspect": "completed"}),
    "past-state": Probe("attribute", {"entity": MIRA, "attribute": "attribute-tired"}, {"tense": "past"}),
    "future-reference": Probe("event", {"agent": MIRA, "predicate": RETURN}, {"tense": "future"}),
    "factual-negation": Probe("attribute", {"entity": MIRA, "attribute": READY}, {"tense": "present"}, "negative"),
    "temporal-order": Probe("temporal-event", {"agent": MIRA, "predicate": "event-rest", "anchor": "anchor-meeting"},
                           {"tense": "present", "time-relation": "after"}),
    "condition-real": Probe("real-condition", {"antecedent_agent": MIRA, "antecedent_predicate": ARRIVE,
                                               "consequent_agent": DEVICE, "consequent_predicate": "event-function"},
                            {"tense": "present", "antecedent-polarity": "positive"}),
    "possibility": Probe("event", {"agent": MIRA, "predicate": RETURN}, {"tense": "present", "modal": "possible"}),
    "source-attribution": Probe("attributed-proposition", {"speaker": MIRA, "report_predicate": "report-say",
                                                          "embedded_entity": DEVICE, "embedded_attribute": READY},
                               {"tense": "present", "embedded-polarity": "positive", "embedded-tense": "present"}),
    "quantity": Probe("counted-action", {"agent": MIRA, "predicate": "transitive-carry", "patient": "countable-book"},
                      {"tense": "present", "quantity": 2}),
    "location": Probe("location", {"entity": MIRA, "location": "location-in_house"}, {"tense": "present"}),
    "instruction": Probe("directive", {"predicate": WAIT}, force="DIRECT"),
    "prohibition": Probe("directive", {"predicate": WAIT}, polarity="negative", force="DIRECT"),
    "obligation": Probe("event", {"agent": "subject-you", "predicate": "event-wait"},
                        {"tense": "present", "modal": "obligatory"}),
    "conditional-instruction": Probe("conditional-action", {"predicate": WAIT, "antecedent_agent": MIRA,
                                                           "antecedent_predicate": ARRIVE},
                                     {"antecedent-polarity": "positive"}, force="DIRECT"),
}


def practical_catalog() -> dict:
    """Describe the supported practical scope independently of any installation."""
    return {
        "schema_version": "1.0",
        "profile_family": "defluens-practical-1",
        "scope_status": "official",
        "languages": [
            {"locale": locale, "gf_code": gf_code, "label": label,
             "runtime_profile": f"defluens-practical-{locale}-1"}
            for locale, (gf_code, label) in PRACTICAL_LANGUAGES.items()
        ],
        "intents": list(PROBES),
    }


def make_request(*, language: str, locale: str, intent: str, source_refs: list[str]) -> dict:
    """Build a sourced probe without substituting a grammatical surface."""
    if language not in PRACTICAL_LANGUAGES:
        raise ValueError(f"Language outside the practical scope: {language}")
    if not re.fullmatch(language + r"(?:-[A-Za-z0-9]{2,8})*", locale, flags=re.ASCII | re.IGNORECASE):
        raise ValueError("The practical locale must match the language code and its optional subtags")
    probe = PROBES[intent]
    if not source_refs or any(not isinstance(ref, str) or not ref.strip() for ref in source_refs):
        raise ValueError("Every practical probe requires explicit source references")
    nodes, arguments, qualifiers = [], [], []
    for role, symbol in probe.roles.items():
        node_id = f"n_{role}"
        kind = "entity_ref" if symbol.startswith("subject-") else "concept_ref"
        key = "external_ref" if kind == "entity_ref" else "concept_ref"
        nodes.append({"id": node_id, "kind": kind, key: f"defluens:{symbol}"})
        arguments.append({"role_ref": f"role:{role}", "value_id": node_id})
    for feature, value in probe.features.items():
        node_id = f"q_{feature.replace('-', '_')}"
        kind = "quantity" if feature == "quantity" else "literal"
        nodes.append({"id": node_id, "kind": kind, "value": value})
        qualifiers.append({"qualifier_ref": f"qualifier:{feature}", "value_id": node_id})

    runtime_id = f"defluens-practical-{language}-1"
    request = {
        "schema_version": "1.0", "semantic_graph": {
            "graph_id": "g:defluens-practical", "nodes": nodes, "statements": [{
                "id": "s1", "predicate_ref": f"defluens:relation-{probe.relation}", "arguments": arguments,
                "qualifiers": qualifiers, "polarity": probe.polarity, "source_refs": list(source_refs),
            }],
        },
        "obligations": [{"obligation_id": "o1", "semantic_refs": ["s1"], "force": probe.force,
                         "ordering": "FIXED", "source_refs": list(source_refs)}],
        "context": {"target_language": language, "target_locale": locale, "channel": "offline-build",
                    "register": "encyclopedic"},
        "constraints": {"allowed_block_kinds": ["utterance"], "opening_policy": "forbidden",
                        "closing_policy": "forbidden", "list_policy": "forbidden", "output_format": "structured"},
        "capability_profile": runtime_id, "runtime_selector": {"runtime_set_id": runtime_id},
    }
    identity = json.dumps(request, ensure_ascii=False, sort_keys=True, separators=(",", ":")).encode("utf-8")
    request["request_id"] = "sha256:" + sha256(identity).hexdigest()
    return request
