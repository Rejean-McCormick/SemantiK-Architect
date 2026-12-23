<!-- koa-lexical-patrimony-20261223:begin -->
> **Actualisation linguistique — 23 décembre 2026.** Réutiliser diK ML6/R7 et les PGF manifestés pour la réalisation; le moteur inverse appartient à SenTient/diK, pas à Architect. Lire [l’actualisation et les instructions de reprise](ai/REPRISE_PATRIMOINE_LEXICAL_2026-12-23.md) avant ce chantier. Les contrats propriétaires, verrous, pins et décisions explicites restent prioritaires. Aucun build, test terrain, admission, activation ou publication n’est déclenché par cette note.
<!-- koa-lexical-patrimony-20261223:end -->

# Start Here

<!-- koa-gf-candidate-patrimony-20261223:begin -->
## Existing GF candidates - 2026-12-23

[GF candidate inventory and AI reuse instructions](reference/GF_CANDIDATE_PATRIMONY_2026-12-23.md)

The owner inventory identifies 44 distinct locked compositions across 52
locations. 41 are eligible for a separate candidate-only package, two
already have their five inputs distributed, and one simulated fixture is
excluded. Locate and reuse existing exact lock identities before any build.
No release, new qualification or activation is implied.
<!-- koa-gf-candidate-patrimony-20261223:end -->


<!-- koa-runtime-distribution-20261223:begin -->
## Published RuntimeSets - 2026-12-23

The existing Konstellation FR RuntimeSets are now publicly distributed. Read the dated installation and usage guide before proposing additional runtime development.

[RuntimeSet distribution & usage](reference/RUNTIMESET_DISTRIBUTION_2026-12-23.md)
<!-- koa-runtime-distribution-20261223:end -->


Status: **normative navigation**

## Purpose

This documentation defines SemantiK Architect from first principles. The locked contracts in this repository are the implementation authority.

## Normative words

The terms **MUST**, **MUST NOT**, **SHOULD**, **SHOULD NOT**, and **MAY** are normative requirements in the RFC 2119 sense.

## Read in this order

1. `01_PRODUCT_CHARTER.md`
2. `02_ARCHITECTURE_LOCK.md`
3. `03_DOMAIN_MODEL_LOCK.md`
4. `04_COMMUNICATION_SEMANTICS_LOCK.md`
5. `05_LANGUAGE_PLANNING_LOCK.md`
6. `06_SA_GF_CONTRACT_LOCK.md`
7. `07_LEXICAL_CONTRACT_LOCK.md`
8. `08_RUNTIME_ARTIFACT_LOCK.md`
9. `09_LANGUAGE_CONFORMANCE_LOCK.md`
10. `10_PORTS_ADAPTERS_LOCK.md`
11. `11_FAITHFULNESS_LOCK.md`
12. `12_FAILURE_ERROR_LOCK.md`
13. `14_TESTING_RELEASE_LOCK.md`
14. `16_AI_IMPLEMENTATION_GUARDRAILS.md`
15. `17_REPOSITORY_STRUCTURE_LOCK.md`
16. `21_INTERFILE_CONTRACT_LOCK.md`

## Three categories of design decision

### Locked

Stable boundaries and invariants. Changing them requires an ADR and, where applicable, a schema/contract version bump.

### Extensible

The shape and extension mechanism are locked, but registries/vocabularies can grow without redesign. Examples: semantic predicate vocabulary, SA↔GF operation catalog, conformance profiles.

### Experimental

Optional adapters, research backends, or future functionality. Experimental code MUST remain behind a port and MUST NOT redefine the canonical path.

## AI implementation rule

If an implementation agent encounters ambiguity between plausible designs, it MUST NOT silently invent a new architecture. It must follow the locks, choose the smallest compliant implementation, and record unresolved design questions rather than introducing unapproved abstractions.

## Current implementation

See [`22_IMPLEMENTATION_STATUS.md`](22_IMPLEMENTATION_STATUS.md) for the exact source code currently present. Architecture documents describe the target contract; the implementation-status file prevents specification from being mistaken for completed code.

<!-- koa-informath-installation-20261223:begin -->
## Informath 0.4 — disponibilité matérielle (2026-12-23)

Informath 0.4 et ses deux PGF officiels sont installés dans
Debian WSL, sans recompilation.

Consulter [la localisation, les identités et les instructions de réutilisation](reference/INFORMATH_0_4_INSTALLATION_2026-12-23.md)
avant toute intervention sur la réalisation mathématique.

Réutiliser l'adaptateur et le RuntimeSet candidat existants.
Installation ne signifie ni conformité ni admission en production.
<!-- koa-informath-installation-20261223:end -->
