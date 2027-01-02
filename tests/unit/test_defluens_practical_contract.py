import json
from pathlib import Path

import pytest

from semantik_architect.adapters.inbound.cli.main import main
from semantik_architect.adapters.realization.gf.bridge import GfBridgeRealizer, GfBridgeSpec
from semantik_architect.application.validation.request_validation import RequestValidator
from semantik_architect.conformance.defluens_practical import PROBES, make_request
from semantik_architect.domain.communication.request import CommunicationRequest
from semantik_architect.domain.errors import SemantikArchitectError
from semantik_architect.domain.language.lexical import LexicalBinding
from semantik_architect.domain.language.realization_unit import RealizationUnit
from tools.prepare_defluens_practical_candidate import STANDALONE_LOCALES, _bridge


def test_official_practical_catalog_has_a_concrete_and_request_for_each_locale(capsys):
    assert main(["defluens-practical-catalog"]) == 0
    catalog = json.loads(capsys.readouterr().out)
    assert catalog["scope_status"] == "official"
    assert catalog["intents"] == list(PROBES)
    rows = {row["locale"]: row for row in catalog["languages"]}
    assert len(catalog["languages"]) == len(rows) == 51
    assert {key: rows[key]["gf_code"] for key in ("moe", "atj", "crj")} == {
        "moe": "Moe", "atj": "Atj", "crj": "Crj"
    }
    assert list(rows) == ("en fr es de nl sv da nb nn fi et af it pt hr ru el ca ia ro "
                          "la sco pl is lv bg ar eu hi mt ne pa-arab ur zh-hans ja ko ms fa th tr moe atj crj abe alq iku mic moh nsk hur pqm").split()
    assert rows["nb"]["gf_code"] == "Nor"
    assert rows["nn"]["gf_code"] == "Nno"
    assert rows["pa-arab"]["gf_code"] == "Pnb"
    assert rows["zh-hans"]["gf_code"] == "Chi"
    profile = Path(__file__).resolve().parents[2] / "profiles" / catalog["profile_family"]
    for locale, row in rows.items():
        assert (profile / f"DefluensPractical{row['gf_code']}.gf").is_file()
        request = make_request(language=locale, locale=locale, intent="factual-present", source_refs=["wordbench:reviewed"])
        assert request["capability_profile"] == row["runtime_profile"]
        assert request["context"]["target_locale"] == locale
        RequestValidator().validate(CommunicationRequest.from_dict(request))
    with pytest.raises(ValueError, match="outside the practical scope"):
        make_request(language="no", locale="no", intent="factual-present", source_refs=["wordbench:reviewed"])
    for language, locale in (("zh-hans", "zh-Hans"), ("pa-arab", "pa-Arab")):
        request = make_request(language=language, locale=locale, intent="quantity", source_refs=["wordbench:reviewed"])
        assert request["context"]["target_locale"] == locale
        assert request["context"]["target_language"] == language
    with pytest.raises(ValueError, match="locale must match"):
        make_request(language="pa-arab", locale="pa-Guru", intent="quantity", source_refs=["wordbench:reviewed"])


def test_practical_cases_keep_quantification_and_reported_scope_in_the_graph():
    assert len(PROBES) == 15
    requests = {key: make_request(language="fr", locale="fr", intent=key, source_refs=["wordbench:reviewed"])
                for key in PROBES}
    for request in requests.values():
        RequestValidator().validate(CommunicationRequest.from_dict(request))

    quantity = requests["quantity"]["semantic_graph"]
    assert next(node for node in quantity["nodes"] if node["kind"] == "quantity")["value"] == 2
    assert {arg["role_ref"] for arg in requests["source-attribution"]["semantic_graph"]["statements"][0]["arguments"]} == {
        "role:speaker", "role:report_predicate", "role:embedded_entity", "role:embedded_attribute",
    }
    assert requests["conditional-instruction"]["obligations"][0]["force"] == "DIRECT"


def test_baseline_bridge_rejects_new_operations_without_the_contract_extension():
    bridge = {"schema_version": "1.0", "contract_version": "1.0", "operations": {
        "clause.real_condition": {"expression": "RealizeCondition"},
    }}
    with pytest.raises(ValueError, match="Unknown SA↔GF 1.0 operation"):
        GfBridgeSpec.from_dict(bridge)
    bridge["contract_version"] = "1.1"
    assert list(GfBridgeSpec.from_dict(bridge).operations) == ["clause.real_condition"]


def _expression(language, operation, slots, *, native_variants=(), **features):
    path = Path(__file__).resolve().parents[2] / "profiles/defluens-core-1/bridge.fr.json"
    bridge = _bridge(json.loads(path.read_text(encoding="utf8")), language=language, native_variants=native_variants)
    spec = GfBridgeSpec.from_dict(bridge)
    unit = RealizationUnit("u1", operation, {}, feature_bindings=features)
    bindings = {role: LexicalBinding("u1", role, entry) for role, entry in slots.items()}
    return GfBridgeRealizer()._expression_for_unit(unit, bindings, spec)


@pytest.mark.parametrize("language", sorted(STANDALONE_LOCALES))
def test_partial_grammars_bound_the_count_and_keep_lexical_contrasts(language):
    books = {"agent": "Mira_Subject", "predicate": "Carry_Action", "patient": "Book_Noun"}
    conditions = {"polarity": "positive", "qualifier.tense": "present"}
    for count in (1, 3):
        with pytest.raises(SemantikArchitectError) as error:
            _expression(language, "clause.transitive_event", books, **conditions, **{"qualifier.quantity": count})
        assert error.value.envelope.code == "SA-GF-001"
    assert "Two_Count" in _expression(language, "clause.transitive_event", books, **conditions,
                                      **{"qualifier.quantity": 2})
    state = {"entity": "Mira_Subject", "attribute": "Ready_Quality"}
    conditions["polarity"] = "negative"
    assert "Negative_Polarity" in _expression(language, "clause.copular_attribute", state, **conditions)
    with pytest.raises(SemantikArchitectError) as error:
        _expression(language, "clause.copular_attribute", {**state, "attribute": "Tired_Quality"}, **conditions)
    assert error.value.envelope.code == "SA-GF-001"


@pytest.mark.parametrize("language", sorted(STANDALONE_LOCALES))
def test_native_extensions_admit_only_their_documented_count_cells(language):
    profile = Path(__file__).resolve().parents[2] / "profiles/defluens-practical-1"
    variants = json.loads((profile / "native-extensions.json").read_text(encoding="utf8"))[language]
    books = {"agent": "Mira_Subject", "predicate": "Carry_Action", "patient": "Book_Noun"}
    allowed = {(2, "positive", "present")}
    for key, cell in (("quantity-one", (1, "positive", "present")), ("quantity-three", (3, "positive", "present")),
                      ("quantity-negative", (2, "negative", "present")), ("quantity-past", (2, "positive", "past")),
                      ("quantity-future", (2, "positive", "future"))):
        if key in variants:
            allowed.add(cell)
    for count in (1, 2, 3, 4):
        for polarity in ("positive", "negative"):
            for tense in ("present", "past", "future"):
                features = {"polarity": polarity, "qualifier.tense": tense, "qualifier.quantity": count}
                if (count, polarity, tense) in allowed:
                    assert _expression(language, "clause.transitive_event", books, native_variants=variants,
                                       **features).startswith("RealizeCountedAction ")
                else:
                    with pytest.raises(SemantikArchitectError) as error:
                        _expression(language, "clause.transitive_event", books, native_variants=variants, **features)
                    assert error.value.envelope.code == "SA-GF-001"
