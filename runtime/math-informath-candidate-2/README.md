# Math Informath candidate RuntimeSet 2

Status: **CANDIDATE ONLY — not admitted, not activated, not certified.**

Candidate 1 and its manifests remain unchanged. Candidate 2 uses the same
MathKristal Formula IR, ACL, planner, profiles and Informath adapter. It uses
the official Informath 0.4 Linux runtime, both original PGFs and native
`-base` context, with no grammar compilation or binary redistribution.

The previous real Euler diagnostic (2026-12-23) demonstrated a complete
candidate pipeline in English PURE. The symbol table parser and native
context diagnostic then confirmed these two corrections:

- Use an object mapping for the imaginary unit, not a kind mapping.
- Put auxiliary Dedukti declarations in a separate native base context;
  send only the selected proposition for realization.

The 1.1 registry declares explicit dependencies and orders declarations
before their consumers. The 1.1 config pins the executable, both PGFs and the
original base constants and symbol table from the locally retained, verified
upstream source archive. No private absolute path is stored. Pinning these
resources does not certify linguistic output or type-check the formula.
The native label (e.g. Mathkristal statement) is intentionally preserved;
no arbitrary natural-language output filter or fake output is used.

## Local resources

Debian WSL: source the existing
`$HOME/.local/opt/informath-0.4/env.sh` and use the installed Python 3.12+.
See [installation and resource identities](../../docs/reference/INFORMATH_0_4_INSTALLATION_2026-12-23.md).

No download, rebuild, activation, or alternate grammar is required.

## Remaining work

- Execute the consolidated adapter on the existing Euler projection.
- Establish target-language/profile conformance (en, fr, de, sv are candidates).
- Establish formal type/symbol fidelity and round-trip limitations.
- Determine a stable semantic treatment of native proposition labels if needed.
- Extend the existing offline candidate qualification and release validator
  for the new schema only after evidence. The new adapter explicitly refuses
  native context on non-CANDIDATE descriptors; do not bypass this protection.
- Admission and activation are separate, explicit steps.

No conformance evidence is claimed for candidate 2 by its creation.
