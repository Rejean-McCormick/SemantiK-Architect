# Defluens pratique 1.1

Le profil pratique officiel couvre 51 langues et 15 intentions. La commande `semantik-architect defluens-practical-catalog` affiche les locales et le profil RuntimeSet exact de chacune. Les requêtes de contrôle conservent les rôles et les références aux sondes du lot WordBench. Les constructions RGL restent dans les concrets GF de chaque langue. Le pont 1.1 consomme les arguments de la condition, du discours rapporté, de la consigne conditionnelle, de la quantité et des modalités. Les profils Core 1 conservent leur contrat 1.0. [Périmètre, preuves et vérification de l’activation](../../docs/25_DEFLUENS_PRACTICAL_HANDOFF.md)

Les onze langues autochtones utilisent des concrets autonomes. Le préparateur exige les 765 cas du catalogue. L’option --allow-provisional permet de rejouer les cas en attente de revue dans un environnement privé. Les identifiants `zh-hans` et `pa-arab` reprennent les codes WordBench `zh-Hans` et `pa-Arab` en minuscules. La réalisation GF joint les caractères du chinois, du japonais et du thaï.

Pour construire un candidat local, préparer les entrées SemantiK depuis le lot WordBench revu, puis compiler avec le constructeur WordBench existant. Exemple PowerShell depuis `C:\mycode\Grammatical-Framework`.

```powershell
$sa = 'C:\mycode\SemantiK_Architect\SemantiK_Architect'
$python = "$sa\.venv\Scripts\python.exe"
$stage = 'build\practical-inputs-rejeu'
$candidate = 'build\defluens-practical-en-1-rejeu'
& $python -X utf8 "$sa\tools\prepare_defluens_practical_candidate.py" --output $stage --catalog GF_Wordbench\pilots\practical_generation_v1\language_catalog.json --review build\qualification-51\qualification-51.json --languages en --allow-provisional
& $python -X utf8 GF_Wordbench\tools\build_semantik_profile3_candidate.py --semantik-root $stage --gf-exe gf-3.12-windows\gf.exe --rgl-root gf-rgl --profile defluens-practical-en-1 --output $candidate
$env:PYTHONPATH = "$sa\src"
$env:SEMANTIK_GF_EXECUTABLE = (Resolve-Path 'gf-3.12-windows\gf.exe').Path
& $python -X utf8 -m semantik_architect.adapters.inbound.cli.main conformance --candidate-dir $candidate --runtime-set-id defluens-practical-en-1 --suite "$candidate\conformance.suite.json" --output "$candidate\conformance.evidence.json"
```

La conformance compare le contenu des 15 énoncés aux phrases de lecture WordBench sans leur ponctuation terminale. Le rendu Spek traite la séparation des blocs. La revue linguistique et l’activation d’un RuntimeSet suivent le parcours de l’Orchestrateur.

Pour produire la requête d’une seule intention à partir d’une référence explicite, lancer `python -m semantik_architect.adapters.inbound.cli.main defluens-practical-request --language fr --intent condition-real --source-ref wordbench:condition-real`. La sortie JSON peut être consommée par le parcours `preview-candidate` et par l’import Spek avec le résultat SemantiK correspondant.

## Variantes des onze grammaires autonomes

Ajouter `--extended` à la préparation avec `--allow-provisional` pour charger les modules GF privés. L’inventaire `native-extensions.json` indique les variantes proposées à la revue. Le pont contrôle le nombre, le temps, la polarité et les rôles lexicaux. Le nouvel inventaire garde les 15 témoins de chaque langue. Les combinaisons supplémentaires demandent une validation linguistique. Le contrôle `tools/check_defluens_practical_variants.py` exige une forme distincte du témoin ou un refus explicite `SA-GF-001` selon le périmètre du concret.
