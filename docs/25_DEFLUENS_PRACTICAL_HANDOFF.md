# Ars Magna Defluens practical profile in SemantiK Architect

`defluens-practical-1` is the official 20-language profile for 15 practical communication intents. The SemantiK CLI lists the supported scope and its exact RuntimeSet profile IDs.

```sh
semantik-architect defluens-practical-catalog
semantik-architect defluens-practical-request --language el --intent condition-real --source-ref wordbench:condition-real
semantik-runtime-orchestrator inspect-profile --runtime-root runtime --language el --profile defluens-practical-el-1
```

The SA↔GF 1.1 bridge covers real conditions, attributed propositions, conditional directives, temporal order, modality and quantity. Each language has a compiled candidate under `defluens-practical-<locale>-1`. For example, Bokmål uses `nb` and GF `Nor`, while Nynorsk uses `nn` and `Nno`. [Build and conformance commands](../profiles/defluens-practical-1/README.md)

The 31 December qualification produced 300/300 private GF → SemantiK → Spek realizations and 20/20 Orchestrator plans. The WordBench lot is `20261231T011255Z-4774600`. The shared Grammatical Framework workspace stores the run receipts at `build/spek-remediation-20/LISEZ-MOI.md` and the phrase-level review at `build/spek-remediation-20/revue-300-phrases.csv`. The recorded installation has zero active practical profiles. Named linguistic review and release remain open.

WordBench builds GF language implementations. SemantiK Architect owns canonical semantic planning and the SA↔GF contract. Runtime Orchestrator owns promotion and rollback. Defluens and Spek consume the results through their operator interfaces.

## Historical 14-language handoff

The read-only `tools/inspect_defluens_handoff.py` remains available for inspecting older WordBench probe handoffs against the SA 1.0 registry. Its results describe operation mappings in that development handoff. The SA 1.1 candidate has its own PGF, bridge, lexical artifacts, suite and lock.
