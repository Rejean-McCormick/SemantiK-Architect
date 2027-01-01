# Ars Magna Defluens practical profile in SemantiK Architect

`defluens-practical-1` is the official 51-language profile for 15 practical communication intents. The SemantiK CLI lists the supported scope and its exact RuntimeSet profile IDs.

```sh
semantik-architect defluens-practical-catalog
semantik-architect defluens-practical-request --language el --intent condition-real --source-ref wordbench:condition-real
semantik-runtime-orchestrator inspect-profile --runtime-root runtime --language el --profile defluens-practical-el-1
```

The SA↔GF 1.1 bridge covers real conditions, attributed propositions, conditional directives, temporal order, modality and quantity. The candidate identifier is `defluens-practical-<locale>-1`. Bokmål uses `nb` and GF `Nor`, while Nynorsk uses `nn` and `Nno`. Simplified Chinese uses `zh-hans` and GF `Chi`, and Shahmukhi Punjabi uses `pa-arab` and GF `Pnb`. [Build and conformance commands](../profiles/defluens-practical-1/README.md)

The 51-language campaign uses WordBench lot 20270101T215450Z-2765400. The 765 SemantiK conformance checks and 765 Spek previews passed for the private candidates. Assisted review retained 663 cases. The 102 cases awaiting review span the eleven standalone grammars. The evidence is in build/spek-qualification-51. Use --allow-provisional for the diagnostic replay.

The 40-language campaign uses WordBench lot `20270101T172609Z-0817000`. The 600 SemantiK conformance checks and 600 Spek previews passed. The shared workspace stores the locked candidates, the replay and the Orchestrator plans in `build/spek-qualification-40`. All 40 practical profiles require activation for production use.

The 31 December qualification produced 300/300 private GF → SemantiK → Spek realizations and 20/20 Orchestrator plans. The WordBench lot is `20261231T011255Z-4774600`. The shared Grammatical Framework workspace stores the run receipts at `build/spek-remediation-20/LISEZ-MOI.md` and the phrase-level review at `build/spek-remediation-20/revue-300-phrases.csv`. The recorded installation has zero active practical profiles. Named linguistic review and release remain open.

WordBench builds GF language implementations. SemantiK Architect owns canonical semantic planning and the SA↔GF contract. Runtime Orchestrator owns promotion and rollback. Defluens and Spek consume the results through their operator interfaces.

## Historical 14-language handoff

The read-only `tools/inspect_defluens_handoff.py` remains available for inspecting older WordBench probe handoffs against the SA 1.0 registry. Its results describe operation mappings in that development handoff. The SA 1.1 candidate has its own PGF, bridge, lexical artifacts, suite and lock.
