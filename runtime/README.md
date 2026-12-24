# Runtime artifacts

<!-- koa-gf-candidate-patrimony-20261223:begin -->
## Existing GF candidates - 2026-12-23

[GF candidate inventory and AI reuse instructions](../docs/reference/GF_CANDIDATE_PATRIMONY_2026-12-23.md)

The owner inventory identifies 44 distinct locked compositions across 52
locations. 41 are eligible for a separate candidate-only package, two
already have their five inputs distributed, and one simulated fixture is
excluded. Locate and reuse existing exact lock identities before any build.
No release, new qualification or activation is implied.
<!-- koa-gf-candidate-patrimony-20261223:end -->


<!-- koa-runtime-distribution-20261223:begin -->
## Published RuntimeSets - 2026-12-23

The three released Konstellation FR RuntimeSets are distributed through GitHub Releases. The archive includes the original PGF binaries and all referenced artifacts. Source checkout and runtime distribution remain separate.

[RuntimeSet distribution & usage](../docs/reference/RUNTIMESET_DISTRIBUTION_2026-12-23.md)
<!-- koa-runtime-distribution-20261223:end -->


SemantiK Architect executes only immutable, released RuntimeSets. Source control does not ship a language runtime by default.

A typical runtime directory is:

```text
runtime/
  activation.json                 # optional when only one released set matches
  fr-core-2026-09/
    runtime.manifest.json
    capabilities.json
    bridge.json
    lexicon.json
    grammar.pgf
    profile-sa-core-1.json
    conformance-sa-core-1.json
```

`runtime.manifest.json` pins SHA-256 identities for grammar, lexical, bridge and profile artifacts, plus the capability-manifest hash and every conformance-evidence hash.

`activation.json` maps `language|profile` to one released RuntimeSet when multiple released sets coexist. Requests may instead pin `runtime_selector.runtime_set_id`.

The bridge and lexical artifact formats are documented in `docs/reference/GF_BRIDGE_SPEC.md` and the JSON Schemas under `schemas/`.

<!-- koa-informath-installation-20261223:begin -->
## Informath 0.4 — disponibilité matérielle (2026-12-23)

Informath 0.4 et ses deux PGF officiels sont installés dans
Debian WSL, sans recompilation.

Consulter [la localisation, les identités et les instructions de réutilisation](../docs/reference/INFORMATH_0_4_INSTALLATION_2026-12-23.md)
avant toute intervention sur la réalisation mathématique.

Réutiliser l'adaptateur et le RuntimeSet candidat existants.
Installation ne signifie ni conformité ni admission en production.
<!-- koa-informath-installation-20261223:end -->

<!-- koa-informath-native-context-candidate-20261223:begin -->
## Informath native context — candidate 2

See [the new candidate composition and its limits](math-informath-candidate-2/README.md). Reuse the verified upstream binaries and PGFs. Candidate 1 remains immutable. Candidate 2 uses native Dedukti context, an explicit symbol dependency order and pinned runtime identities. No production admission or activation.
<!-- koa-informath-native-context-candidate-20261223:end -->
