# Defluens Core — six semantic families

This **candidate-only** extension uses SemantiK Architect's canonical CommunicationRequest → planning → lexical binding → versioned SA↔GF bridge → GF pipeline. WordBench compiles and hashes its source and PGF; Defluens is a thin UI client.

Six **existing** SA operation IDs: `clause.copular_attribute`, `clause.copular_classification`, `clause.intransitive_event`, `clause.transitive_event`, `clause.locative`, `directive.action`.

Five language concretes use RGL French, English, Croatian, Russian, and Modern Greek. Requests contain 1–8 ordered statements from a bounded input vocabulary. Operations support polarity and tense where applicable. Every language has its own candidate bundle.

The six operations cover a subset of the 15 practical WordBench intentions. Conditional constructions, source attribution and quantified objects require their own SemantiK coverage. The practical probes and the SemantiK suites have separate linguistic reviews.

The SA CLI `defluens-core-catalog` returns bounded options. `defluens-core-request -` takes a JSON recipe on stdin and emits the canonical request. `preview-candidate` then realizes the candidate using an exact PGF built on GF 3.12 by WordBench.

Sources are `DefluensCore.gf` and `DefluensCore{Fre,Eng,Hrv,Rus,Gre}.gf`. The WordBench builder `tools/build_semantik_profile3_candidate.py` accepts `--profile defluens-core-hr-1`, `defluens-core-ru-1`, or `defluens-core-el-1` with the installed GF and RGL. Each new language suite checks its 15 request/result cases with the native `conformance --candidate-dir` command.

GF French v0.11.2: `DefluensCoreFre.gf` lowers `S` to `Utt` before reading `.s` and explicitly qualifies `ParadigmsFre.mkAdv`; see `../../docs/reference/DEFLUENS_GF_FRENCH_MOOD_FIX_v0112.md`. This is a source-level fix pending Windows GF recompilation.
