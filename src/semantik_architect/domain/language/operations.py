from __future__ import annotations

from dataclasses import dataclass

from ..errors import SemantikArchitectError


@dataclass(frozen=True, slots=True)
class OperationDefinition:
    operation_id: str
    semantic_roles: tuple[str, ...]


V1_OPERATIONS: tuple[OperationDefinition, ...] = (
    # Non-factual discourse operations. They carry no domain claim and
    # discharge no business obligation.
    OperationDefinition("discourse.greeting", ()),
    OperationDefinition("discourse.closing", ()),
    OperationDefinition("clause.intransitive_event", ("agent", "predicate")),
    OperationDefinition("clause.transitive_event", ("agent", "predicate", "patient")),
    OperationDefinition("clause.ditransitive_event", ("agent", "predicate", "patient", "recipient")),
    OperationDefinition("clause.copular_classification", ("entity", "class")),
    OperationDefinition("clause.copular_attribute", ("entity", "attribute")),
    OperationDefinition("clause.existential", ("entity",)),
    OperationDefinition("clause.locative", ("entity", "location")),
    OperationDefinition("clause.possession", ("possessor", "possessed")),
    OperationDefinition("clause.passive_event", ("predicate", "patient")),
    OperationDefinition("question.polar", ("proposition",)),
    OperationDefinition("question.content", ("proposition", "queried_role")),
    OperationDefinition("directive.action", ("predicate",)),
    OperationDefinition("coordination.clause", ("members",)),
    OperationDefinition("relative.subject", ("nominal", "predicate")),
    OperationDefinition("relative.object", ("nominal", "predicate", "object")),
    OperationDefinition("nominal.apposition", ("entity", "description")),
    OperationDefinition("comparison.comparative", ("left", "right", "dimension")),
    OperationDefinition("comparison.superlative", ("entity", "set", "dimension")),
    OperationDefinition("math.informalize_formula", ("expression",)),
)

V1_OPERATION_IDS = frozenset(item.operation_id for item in V1_OPERATIONS)

PRACTICAL_OPERATIONS = (
    OperationDefinition("clause.real_condition", (
        "antecedent_agent", "antecedent_predicate", "consequent_agent", "consequent_predicate",
    )),
    OperationDefinition("clause.attributed_proposition", (
        "speaker", "report_predicate", "embedded_entity", "embedded_attribute",
    )),
    OperationDefinition("directive.conditional_action", ("predicate", "antecedent_agent", "antecedent_predicate")),
)
PRACTICAL_OPERATION_IDS = frozenset(item.operation_id for item in PRACTICAL_OPERATIONS)


def operation_ids_for_contract(contract_version: str) -> frozenset[str]:
    if contract_version == "1.0":
        return V1_OPERATION_IDS
    if contract_version == "1.1":
        return V1_OPERATION_IDS | PRACTICAL_OPERATION_IDS
    raise ValueError(f"Unsupported SA↔GF contract version: {contract_version}")


def require_known_operation(operation_id: str) -> str:
    if operation_id not in V1_OPERATION_IDS and operation_id not in PRACTICAL_OPERATION_IDS:
        raise SemantikArchitectError(
            "SA-LANG-003",
            f"Unknown SA↔GF operation: {operation_id}",
            details={"operation_id": operation_id},
        )
    return operation_id
