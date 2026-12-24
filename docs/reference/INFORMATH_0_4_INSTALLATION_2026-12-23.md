# Informath 0.4 — installation et réutilisation

Date : 2026-12-23

Statut : INSTALLÉ — QUALIFICATION NON EFFECTUÉE.

## 1. Provenance officielle

- Dépôt : https://github.com/GrammaticalFramework/informath
- Version : informath-0.4
- Release : https://github.com/GrammaticalFramework/informath/releases/tag/informath-0.4
- Commit : cb11ebc4cf62d3563b547800b6e445c981f1178f
- Plateforme : Debian WSL, Linux x86-64.
- Archives officielles conservées.
- Aucune nouvelle compilation.

## 2. Localisation des ressources

Sur le poste de développement du propriétaire :

| Ressource | Localisation |
|---|---|
| Racine d'installation | `$HOME/.local/opt/informath-0.4` |
| Exécutable | `$HOME/.local/opt/informath-0.4/bin/RunInformath` |
| Sources et données | `$HOME/.local/opt/informath-0.4/informath` |
| PGF anglais | `informath/share/InformathEng.pgf` |
| PGF multilingue | `informath/share/InformathFull.pgf` |
| Environnement | `$HOME/.local/opt/informath-0.4/env.sh` |
| Manifeste | `$HOME/.local/opt/informath-0.4/INSTALLATION-MANIFEST.json` |

Les chemins HOME sont relatifs à l'utilisateur Linux de Debian.

Les archives et une copie du manifeste sont aussi conservées
sous Windows dans :

`%USERPROFILE%\Downloads\Informath_0.4_Official`

## 3. Identités SHA256

### Archives officielles

RunInformath-0.4-linux-x86.tgz

`207f9d0e845b4364fa018cd70ada9eeb3be1d78163c04646bd92b4f69c6b5615`

Informath-grammars-0.4.tgz

`d5228fda1e96618296d56462d892c50a9eb95ac270bdaaf4edb47a091ce025ca`

### Archive source au commit exact

Empreinte calculée localement lors du téléchargement :

`77d3a01afe0308d7f4316394a68a2842cf5b49d0117bf7b868ee6ffaecc8ac36`

### Artefacts installés

RunInformath

`6af77fc8bdb1d092fe2c2f8c8a52341fc9c2e28268674900346554202ca60872`

InformathEng.pgf — 741148 octets

`5393336eaa4578d7f0c21437e2f29d818c7e9bdc4dffa5a4dec1c2249db7797c`

InformathFull.pgf — 80365168 octets

`3b586e68ba114b09b2f956a434de19bef5db43bdaf87f85f3a202e23b22973ad`

## 4. Utilisation de l'environnement

Depuis PowerShell :

    wsl.exe -d Debian

Puis dans Debian :

    . "$HOME/.local/opt/informath-0.4/env.sh"

Ce fichier configure INFORMATH_ROOT et PATH.

Pour accéder au code SemantiK Architect depuis Debian :

    export PYTHONPATH="/mnt/c/mycode/SemantiK_Architect/SemantiK_Architect/src${PYTHONPATH:+:$PYTHONPATH}"

SemantiK Architect requiert Python 3.12 ou plus récent.
Vérifier sa disponibilité avant toute exécution.

Privilégier l'exécution native Linux de l'adaptateur mathématique.
L'exécutable installé est un ELF Linux, non un exécutable Windows.

## 5. Infrastructure SemantiK Architect existante

Réutiliser :

- `runtime/math-informath-candidate-1/`
- `runtime/math-informath-candidate-1/informath.config.json`
- `src/semantik_architect/adapters/realization/informath.py`
- `MathKristalDeduktiEncoder`
- `InformathMathRealizer`
- Le registre de symboles mathématiques existant.
- Les profils `math-pure-1` et `math-natural-1`.

Pipeline :

    MathKristal Formula IR
        -> CommunicationRequest
        -> planification mathématique
        -> Dedukti et table de symboles
        -> Informath / MathCore
        -> GF / PGF
        -> réalisation linguistique

Les codes configurés dans le candidat sont :

- en : Eng
- fr : Fre
- de : Ger
- sv : Swe

Cette configuration ne certifie pas encore ces quatre langues.

## 6. Instructions impératives aux agents IA

1. Rechercher cette installation avant tout téléchargement.
2. Réutiliser les PGF officiels existants.
3. Ne pas reconstruire Informath, MathCore ou les PGF.
4. Ne pas substituer une version plus récente implicitement.
5. Ne pas reconstruire un encodeur Dedukti parallèle.
6. Ne pas créer un second adaptateur Informath.
7. Ne pas modifier les manifestes immuables existants.
8. Ne pas contourner les barrières RELEASED/conformance.
9. Ne pas confondre disponibilité matérielle et qualification.
10. Ne pas republier les binaires tiers sans examen des licences.

## 7. Complément restant à réaliser

L'installation de la dépendance externe est terminée.

Pour compléter l'intégration :

- Identifier le Python compatible déjà disponible dans Debian.
- Réutiliser le parcours natif de réalisation mathématique.
- Examiner les mécanismes existants de qualification candidate.
- Compléter uniquement la lacune effectivement identifiée.
- Associer les identités de l'exécutable et des PGF à une
  composition mathématique reproductible.
- Établir les preuves de conformité des langues et profils visés.
- Procéder séparément à l'admission du RuntimeSet.

Le parcours GF générique de CandidateConformance ne doit
pas être supposé compatible avec Informath sans examen.

Aucune activation automatique.

## 8. État constaté lors de l'installation

- Archives vérifiées par SHA256.
- Exécutable Linux x86-64 identifié.
- Deux PGF installés sans modification de leurs octets.
- Sources amont conservées au commit exact.
- Aucune compilation.
- Aucune exécution fonctionnelle d'Informath.
- Aucune modification des manifestes SemantiK.
- Aucune activation de runtime.

<!-- koa-informath-native-context-candidate-20261223:begin -->
## Informath native context — candidate 2

See [the new candidate composition and its limits](../../runtime/math-informath-candidate-2/README.md). Reuse the verified upstream binaries and PGFs. Candidate 1 remains immutable. Candidate 2 uses native Dedukti context, an explicit symbol dependency order and pinned runtime identities. No production admission or activation.
<!-- koa-informath-native-context-candidate-20261223:end -->
