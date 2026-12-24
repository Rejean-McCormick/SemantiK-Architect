# Informath Mathematical Realization

Status: **candidate integration**

## Responsibility

SemantiK Architect does not implement a second mathematical natural-language grammar. Mathematical `RealizationUnit`s are delegated to Informath, whose MathCore/Informath grammars and GF/RGL concrete syntaxes own the linguistic realization.

```text
Formula IR
  ↓ MathKristal ACL
CommunicationRequest
  ↓ math language planner
math.informalize_formula
  ↓ structural encoder
Dedukti fragment + versioned symbol table
  ↓ Informath
MathCore / Informath
  ↓ GF/RGL
human language
```

## Runtime artifacts

A released math RuntimeSet MUST pin, hash and validate:

- one `informath-config*` artifact;
- one `math-symbol-registry*` artifact;
- the capability profile;
- conformance evidence for every released language/profile.

The config maps BCP-47/SA language codes to Informath concrete codes and declares separate argument sets for `PURE` and `NATURAL` modes.

## Symbol registry

The symbol registry maps stable MathKristal semantic references to:

- a Dedukti identifier;
- an explicit Dedukti declaration;
- an Informath/GF symbol-table mapping;
- optional Wikidata, OpenMath and MMT alignment identifiers.

Unmapped symbols fail closed. Wikidata Lexemes remain generic lexical knowledge; the symbol registry carries the grammatical/function mapping needed to make a formal math identifier realizable by Informath.

## No fallback

If Informath is missing, returns an error/empty result, lacks the target language, or cannot map a Formula IR symbol, SemantiK returns a stable math error. It does not use emergency templates.

<!-- koa-informath-installation-20261223:begin -->
## Informath 0.4 — disponibilité matérielle (2026-12-23)

Informath 0.4 et ses deux PGF officiels sont installés dans
Debian WSL, sans recompilation.

Consulter [la localisation, les identités et les instructions de réutilisation](INFORMATH_0_4_INSTALLATION_2026-12-23.md)
avant toute intervention sur la réalisation mathématique.

Réutiliser l'adaptateur et le RuntimeSet candidat existants.
Installation ne signifie ni conformité ni admission en production.
<!-- koa-informath-installation-20261223:end -->

<!-- koa-informath-native-context-candidate-20261223:begin -->
## Informath native context — candidate 2

See [the new candidate composition and its limits](../../runtime/math-informath-candidate-2/README.md). Reuse the verified upstream binaries and PGFs. Candidate 1 remains immutable. Candidate 2 uses native Dedukti context, an explicit symbol dependency order and pinned runtime identities. No production admission or activation.
<!-- koa-informath-native-context-candidate-20261223:end -->
