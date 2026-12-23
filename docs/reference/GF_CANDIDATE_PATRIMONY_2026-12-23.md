# Existing GF candidate runtime resources (2026-12-23)

<!-- koa-gf-candidate-publication-20261223:begin -->
## Public candidate distribution

Published on 2026-12-23 as a GitHub prerelease.

- [Candidate prerelease](https://github.com/Rejean-McCormick/SemantiK-Architect/releases/tag/gf-candidates-2026-12-23)
- [Download the 41 candidate compositions](https://github.com/Rejean-McCormick/SemantiK-Architect/releases/download/gf-candidates-2026-12-23/SemantiK_GF_Candidates_20261223.zip)
- [SHA256 checksums](https://github.com/Rejean-McCormick/SemantiK-Architect/releases/download/gf-candidates-2026-12-23/SHA256.txt)
- [Candidate registry](https://github.com/Rejean-McCormick/SemantiK-Architect/releases/download/gf-candidates-2026-12-23/GF_CANDIDATE_REGISTRY_2026-12-23.json)
- [Distribution manifest](https://github.com/Rejean-McCormick/SemantiK-Architect/releases/download/gf-candidates-2026-12-23/CANDIDATE-DISTRIBUTION-MANIFEST.json)

Archive SHA256:

`55c729e2d79d44a7ea48db04c22277290428f2925a53e46f664de9cd667e1ad4`

Archive size: 3,904,158 bytes.

The prerelease contains 41 distinct existing candidate
compositions and 246 original locked files.
All five distribution assets were verified after upload.

The distribution is attached to source commit
`6e886220ae6d147f8ac89d63fd5821cf0d6346a1`.

This commit is a distribution attachment point, not proof
of the build provenance of every candidate grammar.

Before downloading, locate matching installed candidates using
the registry. If downloading is necessary, verify the ZIP
SHA256, extract into an isolated candidates directory,
and verify SHA256SUMS.txt.

Select the exact runtime_set_id and full pipeline lock SHA256.
Do not copy experimental candidates into the production
RuntimeSet catalog.

The prerelease does not change candidate qualification,
admission or activation status. The distribution manifest
records the preparation state before publication.

<!-- koa-gf-candidate-publication-20261223:end -->


**Status: observed candidate inventory, not a release or activation authority.**

Read [the machine-readable registry](GF_CANDIDATE_REGISTRY_2026-12-23.json)
before requesting a GF compilation, a new lexical bundle, or a new candidate.
The [published Konstellation FR RuntimeSets](RUNTIMESET_DISTRIBUTION_2026-12-23.md)
remain the separate RELEASED distribution.

## 1. What already exists

The owner's inventory observed 202 PGF files (102 distinct hashes),
10,659 GF source files, 75,799 GFO files, 110 selected manifests/locks/configs
and 432 archive paths. These are physical counts, including external GF/RGL
resources, historic copies and test artifacts; they are not counts of original
grammars or production RuntimeSets.

The follow-up inventory identified 52 non-test candidate directory occurrences,
21 logical RuntimeSet IDs and 44 distinct pipeline lock SHA256 identities.
All 260 referenced files matched their respective locks at observation time;
each candidate had all five required inputs.

Of these 44 compositions:

- 38 distinct multilingual-core candidates across 16 language codes;
- 2 Defluens Core candidates (French and English);
- 1 Konstellation French Lab 4 candidate;
- 2 candidates whose five locked inputs are already distributed in the
  released Konstellation FR-1 and FR-3 RuntimeSets (do not redistribute them
  as a second candidate package);
- 1 simulated prototype fixture with a 29-byte placeholder grammar
  (exclude from operational candidate distribution).

The 41 remaining compositions are CANDIDATE, not RELEASED.
No new grammar, lexicon, plan, contract, qualification or activation is
implied by this registry.

## 2. Resolve the existing resources before building

Observed roots on the owner's Windows workstation:

- `C:\mycode\Konstellation\SemantiK_Phrase_Ops_Console\state\multilingual-core-active`
- `C:\mycode\Konstellation\SemantiK_Phrase_Ops_Console\state\multilingual-core-compact-active`
- `C:\mycode\Konstellation\SemantiK_Phrase_Ops_Console\state\multilingual-core-lab`
- `C:\mycode\Konstellation\SemantiK_Phrase_Ops_Console\state\corpus-lab-30`
- `%USERPROFILE%\Downloads\Ars_Magna_Defluens\semantik_candidates`
- GF/WordBench sources and historic evidence:
  `C:\mycode\Grammatical-Framework\GF_Wordbench` and
  `C:\mycode\Grammatical-Framework\ars-magna-defluens\evidence`.

The JSON registry contains the exact observed locations and aliases,
logical ID, language, profile, concrete GF name, pipeline lock hash,
all five pinned input hashes and observed sizes. Interpret
`%USERPROFILE%` on the original workstation. Elsewhere, resolve the
actual installed root; an absent historical path is not proof that the
resource was never built.

The original full inventory and follow-up source report are named
`INVENTAIRE_GF_INFORMATH_20261223.json` and
`PATRIMOINE_GF_PREUVES_EXISTANTES_20261223.json`. They were produced under
the owner's Downloads directory and are not included as raw public logs.

## 3. Composition identity and generation

Select by **logical RuntimeSet ID AND pipeline.lock.json SHA256**.
A logical ID alone does not uniquely identify the bytes.

The existing native candidate lock requires these five files:

- `grammar.pgf`
- `bridge.json`
- `lexicon.json`
- `profile.json`
- `conformance.suite.json`

Reference the original `pipeline.lock.json` alongside them. Do not
normalize line endings, regenerate hashes, merge two generations' files,
rename an internal identity or replace a PGF with one of the same size.

Among the 16 active and 16 compact-active candidates, the following eight
have matching lock identities: da, nl, et, hi, ja, nb, th, ur.
The remaining eight (ca, en, fi, fr, it, pt, es, sv) differ only in
the PGF input, and remain separate compositions. The historical lab
generation contributes 14 further distinct compositions. Do not infer
that the word "active" on a directory denotes deployment activation.

## 4. Published candidate distribution layout

The published candidate prerelease contains exactly 41 distinct
locked input compositions, organized as:

```
candidates/<runtime_set_id>/<full_pipeline_lock_sha256>/
    pipeline.lock.json
    grammar.pgf
    bridge.json
    lexicon.json
    profile.json
    conformance.suite.json
```

The ZIP is not a production runtime root; the archive does not include
runtime.manifest.json, release statuses, production capability manifests,
or activation.json. It contains the original candidate lock and bytes
rather than newly created RuntimeSets.

The registry and checksum list allow a caller to find the exact candidate
without rebuilding. When aliases have identical locks, package one
matching copy, not all copies. Do not overwrite or remove the originals.

Publication, if approved, must be distinct from production releases,
with redistribution rights for included resources reviewed first.
The package preparation itself does not publish, qualify or activate.

## 5. Existing native candidate interface

Use CandidateConformance and the native SA CLI. A candidate cannot be
loaded into the production RuntimeSet catalog merely by copying its PGF.

On the owner workstation, GF 3.12.0 was used for the already released
Konstellation profiles. Use the actual configured GF installation.
When the Python pgf binding is unavailable, the existing adapter uses
the GF executable explicitly set by SEMANTIK_GF_EXECUTABLE.

For authorized development-only preview, supply a complete canonical
CommunicationRequest matching the selected candidate's language,
profile and logical ID. The example below deliberately leaves the
exact directory and request as caller inputs:

```powershell
# Run from the appropriate SemantiK Architect source checkout.
$env:PYTHONPATH = Join-Path (Get-Location) 'src'
$Candidate = 'PATH_TO_EXACT_LOCKED_CANDIDATE'
$Id = 'defluens-core-fr-1'
$Request = 'PATH_TO_MATCHING_COMPLETE_COMMUNICATION_REQUEST.json'

py -3.12 -B -m semantik_architect.adapters.inbound.cli.main `
    --runtime-root runtime `
    preview-candidate $Request `
    --candidate-dir $Candidate `
    --runtime-set-id $Id
```

The CLI must validate the existing lock and fail closed on mismatch.
The optional conformance path is documented by the native CLI, but
no execution is requested by this inventory. See
[the existing Defluens Core candidate contract](DEFLUENS_CORE_CANDIDATE_v08.md)
and [candidate qualification path](DEFLUENS_CORE_QUALIFICATION_v011.md).
Production use must follow the Runtime Artifact and Conformance Locks.

## 6. Evidence boundaries and next steps

The follow-up inventory found 85 historical evidence/suite paths.
54 were conformance suite definitions, not evidence that they passed.
The Defluens FR and EN build reports declare PGF_BUILT_CANDIDATE_ONLY
with matching PGF identities; they explicitly do not claim release,
activation or linguistic certification. The 14-language WordBench batch
declares completed_unverified. The historical simulated prototype's
PASS cannot be treated as real GF qualification of its placeholder.

- First reuse the 41 preserved compositions where their exact scope fits.
- Before qualification, recover existing execution evidence and pin the
  exact lock; do not infer success from a suite or build report.
- Where evidence is insufficient, qualify only the selected compositions
  using the existing official SA/GF/orchestrator gates, when authorized.
- Do not migrate, duplicate, invent or patch grammar resources by default.
- The Informath candidate configuration and symbol registry exist;
  RunInformath was not located in the inspected Windows paths or PATH.
  Resolve its possible existing installation (including WSL) before
  deciding to install or build anything.
- Keep GF/RGL, Defluens, SemantiK and Informath authority boundaries;
  no second planner, hidden renderer or implicit activation.

The source report captures owner-local observations; neither the local
package preparation nor this documentation constitutes independent
external validation or a new conformance execution.

## 7. AI agent rules / consignes IA

Avant de proposer un nouveau build GF, lire le registre JSON, résoudre
les chemins, vérifier l'identité exacte du verrou et réutiliser les
cinq artefacts existants. Les 44 compositions ne sont pas 44 profils
de production. Les deux compositions déjà distribuées et le prototype
simulé sont exclus du paquet candidat. Les 41 autres restent candidats.

Ne jamais sélectionner implicitement une variante d'un identifiant
logique, écraser une ressource existante, annoncer une qualification
non démontrée, promouvoir un candidat ou modifier une activation.
Les documents normatifs du dépôt et les décisions explicites du
propriétaire conservent leur autorité.
