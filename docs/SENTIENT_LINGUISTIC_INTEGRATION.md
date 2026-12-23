<!-- koa-lexical-patrimony-20261223:begin -->
> **Actualisation linguistique — 23 décembre 2026.** Réutiliser diK ML6/R7 et les PGF manifestés pour la réalisation; le moteur inverse appartient à SenTient/diK, pas à Architect. Lire [le guide du patrimoine lexical et des compléments](ai/REPRISE_PATRIMOINE_LEXICAL_2026-12-23.md) avant ce chantier. Les contrats propriétaires, verrous, pins et décisions explicites restent prioritaires. Aucun build, test terrain, admission, activation ou publication n’est déclenché par cette note.
<!-- koa-lexical-patrimony-20261223:end -->

# SemantiK-Architect — intégration du système linguistique kOA

**Statut : orientation candidate de reprise, 21 décembre 2026.** Cette page complète les documents existants; elle ne remplace ni les contrats propriétaires, ni les pins, ni les preuves et états historiques. Aucun nouveau runtime, contrat wire ou admission livré ici.

## Responsabilité

Connaissance vers langage : structure CommunicationRequest, planification et liaison lexicale, délégation GF/MathCore/Informath. Ne possède pas la compréhension SenTient.

## État documenté

1.3.0-alpha.2; frontière portable kristal_state/6.0, profils math candidats, contrat lexical LOCKED. Les réalisations candidates ne prouvent pas un cycle texte→Kristal→texte.

## Travaux et frontière de consommation

Conserver `CommunicationRequest`/`CommunicationPlan`, ACL et pins existants. L'analyse SenTient peut fournir une proposition candidate; conversion vers la demande de communication seulement via le contrat propriétaire approprié, après validation du périmètre. Ne pas ajouter un parseur inverse à Architect. Les deux phases lexicales (preflight, binding) restent distinctes; les artefacts diK et GF doivent conserver ID/locale/catégorie/valence et provenance. Garder le même sens, négation, modalité, quantité, rôles et portée lors d'une réalisation en fr/en puis d'une analyse SenTient. Signaler non-réversibilité, ambiguïté et manque de réalisation; aucun fallback caché. MathCore/Informath restent propriétaires de leur domaine. Les extensions de contrat nécessitent proposition et tests séparés.

## Invariants de reprise

- **Cap :** texte → interprétation sémantique candidate (SenTient) → validation par les propriétaires → Kristal → plan et réalisation (SemantiK Architect / GF). Le parcours direct Skope/Kristalizer et les voies EncyK assistées par IA restent distincts et valables. SenTient est facultatif pour une source déjà structurée.
- **Profil strict candidat :** aucune inférence par modèle entraîné à l'exécution (pas de LLM, embeddings, classifieur neuronal, classement appris). Ressources externes produites par des méthodes statistiques : observations avec provenance et politique explicite, jamais vérité ni sélection implicite; leur admission reste à décider. IA de développement et moteur d'exécution sont distincts.
- Une forme, un lexème, un sens, une fonction GF, un synset/ILI et un Q/P sont des identités distinctes. KQ/KP exige son namespace et le contrat autorisé; l'espace projeté `wikidata` ne crée aucune équivalence dans un autre namespace. KA/KS et valeurs demeurent sous autorité Framework/producteur. Aucun rapprochement par chiffres, similarité, score ou traduction seul.
- Ne pas masquer ambiguïtés, absence, recherche tronquée, déclarations non vérifiées, fallback affichage, modalité, négation, temporalité ou provenance. Un repli anglais de diK n'est pas une traduction grammaticale de la langue demandée.
- Réutiliser ressources et reçus existants. Ni appel réseau implicite, ni recompilation globale de diK, ni nouveau dump, ni activation RuntimeSet, ni écriture canonique, ni publication/push. Une action autorisée suit les contrats et tests du propriétaire.
- Ne jamais annoncer une capacité opérationnelle ou une certification depuis un plan, une fixture ou une sélection de langues. Conserver les anciens contrats, preuves, historiques et versions dans leur périmètre; toute évolution incompatible nécessite une décision du propriétaire.

## Consulter les autorités

- Vue d'ensemble : `kOA-Digital-Ecosystem : docs/2-Technical-Reference/40-integration/multilingual/SENTIENT_LINGUISTIC_ARCHITECTURE.md` (résoudre le dépôt via C0; ne pas supposer un chemin Git/branche).
- Navigation IA locale : [guide de reprise IA](ai/SENTIENT_LINGUISTIC_NAVIGATION.md).
- Dépôts partenaires : SenTient, diK, GF_Wordbench, Ars-Magna-Defluens. Leurs guides `docs/SENTIENT_LINGUISTIC_INTEGRATION.md` (`Docs/` pour SenTient) décrivent leur propre frontière.

### Sources locales (documents existants, contrats propriétaires conservés)

- [docs/MULTILINGUE_ARCHITECTURE.md](MULTILINGUE_ARCHITECTURE.md)
- [docs/reference/GF_BRIDGE_SPEC.md](reference/GF_BRIDGE_SPEC.md)
- [docs/reference/DIK_LEXICAL_CANDIDATE_INSPECTION_v09.md](reference/DIK_LEXICAL_CANDIDATE_INSPECTION_v09.md)
- [docs/reference/SA_GF_OPERATION_CATALOG_V1.md](reference/SA_GF_OPERATION_CATALOG_V1.md)
- [docs/07_LEXICAL_CONTRACT_LOCK.md](07_LEXICAL_CONTRACT_LOCK.md)
