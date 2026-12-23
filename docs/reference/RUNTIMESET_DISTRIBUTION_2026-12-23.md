# Published RuntimeSets - Konstellation FR

<!-- koa-gf-candidate-patrimony-20261223:begin -->
## Existing GF candidates - 2026-12-23

[GF candidate inventory and AI reuse instructions](GF_CANDIDATE_PATRIMONY_2026-12-23.md)

The owner inventory identifies 44 distinct locked compositions across 52
locations. 41 are eligible for a separate candidate-only package, two
already have their five inputs distributed, and one simulated fixture is
excluded. Locate and reuse existing exact lock identities before any build.
No release, new qualification or activation is implied.
<!-- koa-gf-candidate-patrimony-20261223:end -->


**Publication:** 2026-12-23  
**Status:** Published, immutable RuntimeSet distribution  
**SemantiK Architect source:** 1.3.0-alpha.2  
**Qualified source commit:**
`bbfcdc96466a9f33ef4ee573c415297551e8964c`

## 1. Public distribution

- [GitHub Release](https://github.com/Rejean-McCormick/SemantiK-Architect/releases/tag/runtime-konstellation-fr-2026-12-23)
- [RuntimeSets ZIP](https://github.com/Rejean-McCormick/SemantiK-Architect/releases/download/runtime-konstellation-fr-2026-12-23/SemantiK_Architect_Konstellation_FR_RuntimeSets.zip)
- [SHA256.txt](https://github.com/Rejean-McCormick/SemantiK-Architect/releases/download/runtime-konstellation-fr-2026-12-23/SHA256.txt)
- [Distribution manifest](https://github.com/Rejean-McCormick/SemantiK-Architect/releases/download/runtime-konstellation-fr-2026-12-23/RELEASE-MANIFEST.json)
- [Release notes](https://github.com/Rejean-McCormick/SemantiK-Architect/releases/download/runtime-konstellation-fr-2026-12-23/RELEASE-NOTES.md)

Archive SHA256:

```
11506fe71c28663269d95ff6e0f53b0db317c07c44482182c5bf12c4e7541982
```

Archive size: 31,886 bytes.

The archive contains three complete existing RuntimeSets, including
their original precompiled PGF files, 21 referenced artifacts and
three runtime manifests.

No grammar was rebuilt for this publication.

## 2. Available RuntimeSets

| RuntimeSet | Capability profile | Language | PGF size |
|---|---|---|---:|
| konstellation-fr-1 | konstellation-explorer-1 | fr | 349 bytes |
| konstellation-fr-2 | konstellation-explorer-2 | fr | 2018 bytes |
| konstellation-fr-3 | konstellation-explorer-3 | fr | 2168 bytes |

All three manifests declare RELEASED status.

All use the concrete GF language `KonstellationFre`.

Profile 1 covers the initial structured presentation surface.
Profile 2 extends structured explorer realization.
Profile 3 exercises bounded semantic clause realization,
including transitive events and copular classifications.

The exact admitted operations and coverage are defined by each
RuntimeSet's bridge, capability manifest, profile and conformance suite.

These profiles are not interchangeable merely because they share
the French language or the Konstellation name.

They are not a claim of unrestricted general-purpose French coverage.

### PGF identities

| RuntimeSet | SHA256 |
|---|---|
| konstellation-fr-1 | ccd3ef8ea769d3d66233b316fc3822ff3ea532f117d10f490faee9cd64455268 |
| konstellation-fr-2 | fcc7890d0023eaf3b0531b46a51777bfde24c9d31098c49ab2192bab9a135189 |
| konstellation-fr-3 | 1aa35da074ffb8a0ef923157daaa9a932f120f84d9b868390c7a5b7d95537a2f |

## 3. Locate existing local resources first

Before downloading or compiling anything, inspect the configured
runtime root, existing repository runtime directory and any
previously extracted distribution.

On the original development workstation, the existing resources
were located under:

```
C:\mycode\SemantiK_Architect\SemantiK_Architect\runtime\
```

This is an observed development path, not a mandatory installation
location on other machines.

If the local files already match their runtime manifests, reuse them.

The PGF files are distributed in GitHub Releases, not normally
tracked in the Git source tree.

Their absence from a Git checkout does not establish that the
grammars have never been built.

Do not rebuild or create redundant grammars merely because
the binaries are absent from a source checkout.

## 4. Install the published distribution (PowerShell 7)

Suggested isolated installation location:

```
%LOCALAPPDATA%\Kristal\SemantiK-Architect\RuntimeSets\
```

The following recipe downloads the pinned archive, verifies its
SHA256 and all internal checksums, and extracts into a new
directory. It does not overwrite a functioning installation.

```powershell
& {
    $ErrorActionPreference = 'Stop'

    $Tag = 'runtime-konstellation-fr-2026-12-23'

    $Parent = Join-Path $env:LOCALAPPDATA `
        'Kristal\SemantiK-Architect\RuntimeSets'

    $Destination = Join-Path $Parent $Tag

    if (Test-Path $Destination) {
        throw "Installation already exists: $Destination. Inspect it first."
    }

    $Url = "https://github.com/Rejean-McCormick/SemantiK-Architect/releases/download/$Tag/SemantiK_Architect_Konstellation_FR_RuntimeSets.zip"

    $Expected = '11506fe71c28663269d95ff6e0f53b0db317c07c44482182c5bf12c4e7541982'

    New-Item -ItemType Directory -Path $Parent -Force | Out-Null

    $Stage = Join-Path $Parent ('.stage-' + [guid]::NewGuid())

    New-Item -ItemType Directory -Path $Stage | Out-Null

    try {
        $Zip = Join-Path $Stage 'RuntimeSets.zip'
        $Extracted = Join-Path $Stage 'extracted'

        Invoke-WebRequest -Uri $Url -OutFile $Zip

        if ((Get-FileHash $Zip -Algorithm SHA256).Hash -ine $Expected) {
            throw 'Archive SHA256 mismatch.'
        }

        Expand-Archive -LiteralPath $Zip -DestinationPath $Extracted

        $Checksums = Join-Path $Extracted 'SHA256SUMS.txt'

        foreach ($Line in Get-Content -LiteralPath $Checksums) {
            if ($Line -notmatch '^([a-fA-F0-9]{64})  (.+)$') {
                throw "Invalid checksum entry: $Line"
            }

            $ExpectedFileHash = $Matches[1]
            $Relative = $Matches[2]

            $File = Join-Path $Extracted $Relative

            if ((Get-FileHash $File -Algorithm SHA256).Hash -ine $ExpectedFileHash) {
                throw "Artifact mismatch: $Relative"
            }
        }

        if (Test-Path $Destination) {
            throw 'Destination appeared during installation.'
        }

        Move-Item -LiteralPath $Extracted -Destination $Destination

        Write-Host "Installed and verified: $Destination"
        Write-Host "Runtime root: $Destination\runtime"
    }
    finally {
        if (Test-Path -LiteralPath $Stage) {
            Remove-Item -LiteralPath $Stage -Recurse -Force
        }
    }
}
```

The `runtime` subdirectory is the runtime root provided to
SemantiK Architect.

Neither the archive nor the installation recipe activates a
RuntimeSet in an existing deployment.

## 5. Application and GF prerequisites

The distribution contains language runtime artifacts, not an
installation of Python, GF or the SemantiK Architect application.

Use Python 3.12 or a compatible supported version.

The recorded local qualification used GF 3.12.0.

The SA adapter supports the Python `pgf` binding and, when explicitly
configured, the real GF executable through `SEMANTIK_GF_EXECUTABLE`.

The prior local qualification used the external GF executable.

On the original Windows development workstation:

```powershell
$env:SEMANTIK_GF_EXECUTABLE = 'C:\mycode\Grammatical-Framework\gf-3.12-windows\gf.exe'

& $env:SEMANTIK_GF_EXECUTABLE --version
```

Other systems must use their actual installed GF executable.

Do not install another GF distribution or compile a grammar
without first locating the existing resources.

The compatible source commit is recorded above. For independent
reproduction, use that exact commit in a separate source checkout.

Do not reset or switch an existing development worktree with
uncommitted changes.

## 6. Use the native SemantiK Architect CLI

From the root of the appropriate SemantiK Architect source checkout:

```powershell
$env:PYTHONPATH = (Join-Path (Get-Location) 'src')

$RuntimeRoot = Join-Path $env:LOCALAPPDATA `
    'Kristal\SemantiK-Architect\RuntimeSets\runtime-konstellation-fr-2026-12-23\runtime'

$Module = 'semantik_architect.adapters.inbound.cli.main'
```

List capabilities:

```powershell
py -3.12 -B -m $Module `
    --runtime-root $RuntimeRoot `
    capabilities
```

Validate the artifact composition with the native runtime validator:

```powershell
foreach ($Id in @(
    'konstellation-fr-1',
    'konstellation-fr-2',
    'konstellation-fr-3'
)) {
    py -3.12 -B -m $Module `
        --runtime-root $RuntimeRoot `
        validate-runtime $Id

    if ($LASTEXITCODE -ne 0) {
        throw "Runtime validation failed: $Id"
    }
}
```

These checks are available to the caller. Installing this
documentation does not execute them.

## 7. Select explicitly and render

A CommunicationRequest uses a matching language, capability profile
and RuntimeSet identity.

Relevant request fields, shown as a partial JSON fragment:

```json
{
  "context": {
    "target_language": "fr"
  },
  "capability_profile": "konstellation-explorer-3",
  "runtime_selector": {
    "runtime_set_id": "konstellation-fr-3"
  }
}
```

This fragment alone is not a complete CommunicationRequest.

Use an existing complete example from the pinned source checkout:

```powershell
py -3.12 -B -m $Module `
    --runtime-root $RuntimeRoot `
    render 'profiles/konstellation-explorer-3/requests/K003-classification.json'
```

Preserve the canonical request structure and semantic provenance.

Do not substitute a text-generation fallback for a failed GF
linearization.

## 8. Optional reproduction of existing qualification

The local qualification previously reported PASS for each RuntimeSet's
native validation and real-GF conformance execution.

An independent caller may reproduce the existing conformance suite:

```powershell
foreach ($Id in @(
    'konstellation-fr-1',
    'konstellation-fr-2',
    'konstellation-fr-3'
)) {
    $Suite = Join-Path $RuntimeRoot "$Id\conformance.suite.json"

    py -3.12 -B -m $Module `
        --runtime-root $RuntimeRoot `
        conformance --suite $Suite --runtime-set-id $Id

    if ($LASTEXITCODE -ne 0) {
        throw "Conformance failed: $Id"
    }
}
```

This is reproduction using existing binaries and suites,
not compilation or creation of new RuntimeSets.

Local owner qualification, archived evidence and independent
reproduction are distinct forms of evidence.

The publication does not establish independent external validation.

## 9. Integrity and immutability

The distributed bytes match the original local runtime manifests.

Three differences between the local checkout and the Git source
objects were identified as LF/CRLF differences only:

- konstellation-fr-1/runtime.manifest.json
- konstellation-fr-1/capabilities.json
- konstellation-fr-3/conformance.evidence.json

The original local bytes were preserved in the archive.

Do not reformat, normalize line endings, regenerate JSON or edit
files inside a released RuntimeSet.

A byte-level change requires proper identity and qualification
handling under the existing Runtime Artifact Lock.

## 10. Publication is not activation

The archive intentionally contains no activation.json.

Requests can pin a RuntimeSet explicitly. The existing filesystem
catalog may also select the unique released RuntimeSet for a
matching language/profile.

Where selection is ambiguous, use explicit request pinning or
an approved activation binding.

Do not change a production activation file merely because a
new distribution has become available.

Follow the existing release, readiness, activation and rollback
contracts.

## 11. Explicit exclusions

`math-informath-candidate-1` is not included in this release.

This publication does not promote Informath, Defluens,
additional languages or other PGF artifacts to RELEASED status.

Inventory and reuse existing resources before proposing any
new runtime development.

The packaged distribution metadata records the preparation state
before the release was published. GitHub Release status records
the subsequent publication event.

## 12. Instructions for AI agents

1. Read this guide and the existing RuntimeSet contracts.
2. Locate installed RuntimeSets before downloading anything.
3. Verify the actual manifests, artifact paths and SHA256 identities.
4. Match the exact language and capability profile to the request.
5. Reuse the published PGF rather than rebuilding it.
6. Use native SA interfaces and the real GF backend.
7. Keep language realization separate from semantic authority.
8. Report missing capabilities explicitly.
9. Do not mutate, requalify, activate or publish without authorization.
10. Preserve the difference between owner evidence and independent
    validation.

Related contracts:

- [Runtime Artifact Lock](../08_RUNTIME_ARTIFACT_LOCK.md)
- [Language Conformance Lock](../09_LANGUAGE_CONFORMANCE_LOCK.md)
- [SA/GF Contract](../06_SA_GF_CONTRACT_LOCK.md)
- [AI Implementation Guardrails](../16_AI_IMPLEMENTATION_GUARDRAILS.md)
- [Runtime directory](../../runtime/README.md)

The original repository license is included in the distribution.
