# Dette de traduction

Écarts aux règles de [`Conventions.md`](Conventions.md) dans les mods **déjà traduits** (`TranslationExtractTool\out\`), décisions en attente, travaux prévus. Les vérifications en jeu sont dans [`Verifications_en_jeu.md`](Verifications_en_jeu.md). Les nouvelles traductions doivent suivre les règles directement.

Ce fichier ne contient que **ce qui est ouvert** et les références durables. Ce qui est fait est dans [`Dette_historique.md`](Dette_historique.md) : corrections réappliquées, travaux d'outil terminés, vérifications en jeu. Les cas gardés volontairement sont dans [`Dette_gardes.csv`](Dette_gardes.csv).

Plan :
1. À reprendre (écarts restants)
2. Décisions en attente
3. À vérifier en jeu (renvoi)
4. Traductions et travaux prévus
5. Relevé et cas gardés (renvoi)
6. Vérifié dans le code (renvoi)

## 1. À reprendre

Le relevé complet d'`Audit-Dette.ps1` du 08/12/2026 ne remontait rien (règles : `README.md`, « Relevé de la dette »). Y ajouter tout nouvel écart découvert sur l'existant après un changement de règle.
- **Textes affichés en anglais relevés dans le même rapport, à trier (28/12/2026)** : champs non extraits (`designWord` des missiles de DMS Expedition et Fortified, environ 75 ; `ChooseLabel` / `ChooseDesc` des avant-postes Scorpio, 10 ; couleurs du thème de Semi Random Research, 12 ; `CompManPortableSAM`, 4 ; quelques isolés) ; activités de mécanoïdes « Patrolling. » / « Protects itself. » (46, `ThinkTreeDef`, index décalé selon les mods actifs).
- **Termes officiels à aligner** (relevés le 27/12/2026, état recontrôlé le 30/12/2026 : le reste de la liste est aligné ; anglais à vérifier avant de corriger) : « balise commerciale » (Fantasy Biotech, *trade beacon* propre au mod, 3 textes) ; « accumulation de toxines » → « accumulation toxique » (EPOE Forked: Royalty DLC expansion, toxines du cerveau, peut-être voulu) ; « vitesse de travail globale » → « vitesse générale de travail » (A RimWorld of Magic, 4) ; « corporatiste » pour *corporate*, faux ami (Alpha Props, Vanilla Memes Expanded, VFE Pirates).

## 2. Décisions en attente

Les décisions prises le 09/12/2026 sont notées dans leur point ; ce qui en découle comme travail est au §1.

- **PR vers la traduction officielle** ([`Ludeon/RimWorld-fr`](https://github.com/Ludeon/RimWorld-fr), branche `master`, entretenue par Qux, dernier commit le 26/11/2026 ; processus d'origine : [forum Ludeon](https://ludeon.com/forums/index.php?topic=2933.0) ; signalé par l'utilisateur le 09/12/2026). Corriger à la source les écarts que nous constatons dans l'officiel, plutôt que de les contourner dans le pack. Vérifié dans `master` le 09/12/2026, encore présents :
  - **Envoyées, à suivre** (`PR\RimWorld-fr_lots`, `PR\README.md`) : [629](https://github.com/Ludeon/RimWorld-fr/pull/629) (textes, navettes), [630](https://github.com/Ludeon/RimWorld-fr/pull/630) (armes uniques, Empire, grammaire des interactions), [631](https://github.com/Ludeon/RimWorld-fr/pull/631) (noms générés), le 22/12/2026 ; compléments de 629 et 631 et PR 632 à 637 (descriptions d'idéologies, fautes restantes, textes absents, termes unifiés, `Constats\Constats_officiel_suite_2026-12-27.md`), le 27/12/2026. En attendant leur livraison, le mod provisoire `FrenchOfficialFixes` les applique ;
  - une fois les PR reprises par le jeu : régénérer `Officiel.csv`, retirer les lignes « 4e PR » de `Remplissage_exclusions.csv` et `Dette_gardes.csv`, puis retirer `FrenchOfficialFixes` ;
  - *psycaster* = « psylanceur » (choix de l'utilisateur du 27/12/2026, appliqué au pack) : 11 textes officiels disent encore « psycho-sensible », « unité psychique » ou « lanceur de sorts psychiques » ; à proposer en PR et à ajouter à `FrenchOfficialFixes`, clés dans `Constats\Constats_psylanceur_2026-12-27.md` §3 ;
  - à trier : incohérences de la colonne `variantes` d'`Officiel.csv`.
- **Français embarqué de mauvaise qualité** : PR envoyées pour tous les mods qui ont un dépôt ; suivi dans `PR\Suivi_PR.csv`, règle dans `Inventaire\README.md`. Quand une PR est acceptée et publiée : retirer le mod d'`Inclusions.csv`, puis du pack, et passer le registre `Francais_embarque.csv` à « retiré du pack ». Reste, pour l'utilisateur : signaler à l'auteur de RimPacts les 199 textes manquants et l'écart aux noms officiels des factions (le mod reste exclu).

## 3. À vérifier en jeu (renvoi)

Dans [`Verifications_en_jeu.md`](Verifications_en_jeu.md), rangé par écran du jeu (déplacé le 09/12/2026).

## 4. Traductions et travaux prévus

Les comptes rendus des familles terminées (jusqu'au 02/12/2026) sont dans `Dette_historique.md` §5 ; les constats et relais datés, dans [`Constats\`](Constats/README.md). Ne restent ici que les points ouverts qu'ils citent.

- **Prochains mods à inclure** (proposés le 12/12/2026, état recontrôlé le 30/12/2026 ; ajout de chaque mod décidé par l'utilisateur, famille confirmée avant ; mesures et références de chacun : `Inventaire\Francais_embarque.csv` et compte rendu du 12/12 dans `Dette_historique.md` §6) :
  - **sans français, ou partiel** : Prison Labor (204 textes, forte demande), Animals Logic (75), Map Designer (292, traduction tierce complète), Planning Extended (171), RimCities (167), Character Editor (39), Stonecutting Extended (276), VGP Vegetable Garden (493), LWM's Deep Storage (144), Misc. Training (41), Misc. Robots (136), Real Ruins (384), Tilled Soil (7), Common Sense (88, français embarqué passable) ;
  - **à mesurer** : Melee Animation, Damage Indicators, Increased Stack, Designator Shapes, Rimsenal (Hair, Augmented Vanilla, Security), ISEKAI RPG Leveling (traduction tierce à 78 %) ;
  - **gros mods patchés par le pack** : Sparkling Worlds - Full Mod (404, Haute technologie), Save Our Ship 2 (2 700), Big and Small - Framework et sa série (≈ 18 mods, ≈ 4 330 textes, Biotech ; Big and Small Furniture - More Medieval Overhaul Beds écarté) ;
  - **traités par PR, hors pack** : Dubs Skylights, Rimefeller, Rimatomics, Dubs Central Heating, Dubs Performance Analyzer, Show Me Your Hands (envoyées), Roads of the Rim (acceptée), Map Preview (abandonnée) ; Zombieland, Camera+ et Stack XXL ont un bon français ;
  - **écartés pour l'instant** : Combat Extended (23 500 textes, écosystème de traductions propre) ; mods sans demande française (`abonnesTradFr` = 0) sauf s'ils sont patchés par le pack.
- **Famille Médiéval et fantastique**, restes : pack de classes de Kure pour RimWorld of Magic (3823397177), Rim of Madness (candidats). Limite : le préfixe « Repairing: » des parties de forgelier en réparation (`TabulaRasa.DefModExt_RegrowingPart.labelText`) reste en anglais (champ non extrait).
  - Ne pas aligner Progression: Attire et ProgressionLESS: Attire sur Medieval Overhaul (décision de l'utilisateur du 24/12/2026 : les deux traductions coexistent, celle de Progression l'emporte quand il est actif) : hounskull, zweihander, padded, chain flat-top.
  - RimWorld of Magic: Aetheric : extraire par l'identifiant du Workshop (`3823345404`), le packageId désigne aussi l'ancienne version 1.6. Les listes de titres des grimoires et des manuels sont plus longues qu'en anglais à dessein : ne pas les « aligner ». Défauts du mod d'origine : [constat](Constats/Constats_RimWorld_of_Magic_Aetheric_2026-12-25.md).

### Points ouverts des familles traduites

- **Termes de compatibilité de Progression** (09/12/2026, décision de l'utilisateur) : tous les mods Progression et Progressionless (`ferny.progression*`, `cruesoe.progressionless*`) découpent la recherche en un projet par objet, souvent d'un autre mod (préfixes de clé `Ferny_MO_` et `DankPyon_` = Medieval Overhaul, `Ferny_Bionics_<mod>_`…). Un terme validé pour une de ces recherches nomme donc l'objet d'un autre mod : s'il est absent de `out` (Bionic Modularity, Ushanka's Biological Warfare, Cellcycle Acceleration, Injector Implant, Big and Small, Die for me, Security Clearance…), le terme est marqué « à vérifier dans le mod d'origine » au glossaire ; si ce mod devient à traduire, partir de ces termes et vérifier qu'ils collent à ses textes (sinon corriger les deux). S'il est déjà dans `out` (Integrated Implants, Alpha Implants, VRE Android, Ushanka's Hacking Expansion…), la recherche reprend ses termes (`bionics_fill` du 09/12 : nom et description de l'objet), à reprendre en complément si sa traduction change.
- **Termes revus le 08/12/2026** (`Constats\Constats_termes_a_valider_2026-12-08.md`, clos) : tous au glossaire, appliqués dans `out`. Restes : la liste Odyssey du 29/11, jamais écrite, à relire avec l'audit « même libellé traduit différemment » ; passions de Vanilla Skills Expanded (fixées avec Alpha) et niveaux de préceptes d'Alpha Memes à recouper avec l'officiel d'Ideology, avec la famille Alpha.
- **LFS UI Rethemed** (24/12/2026) : 23 mods traduits. Restes : l'extracteur prend pour du texte 103 expressions de code (chemins C# lus par les mods : `PresetSourceDef`, `CardBlockDef.value`, `FactionCardDef.showWhen`…), laissées à `TODO` et listées dans `Inventaire\Textes_gardes.csv`, à exclure de l'extraction ; `--check` signale `UIRethemedInspectorTabs_Social_StatIncapableTip` sans `{PAWN_objective}` (voulu, phrase tournée sans pronom) et environ 110 `TROP LONG` de quelques caractères, à raccourcir seulement si un texte est coupé en jeu.
- **Textes sans anglais utilisable** : `CMCBioBase.description` (CeleTech Arsenal MKIII), `DMS_AMO_Beast.description` et les descriptions des 5 sols en pavés de Erin's Cottage Collection valent « TODO » dans l'anglais du mod ; `VTE.HasDestroyedItem` écrit `{PAWN_pronon}` (faute du mod, notre texte utilise `{PAWN_pronoun}`, `--check` le signale). `Status-Translations.ps1` compte donc 6 entrées restantes, sans rien à traduire.
- **Titres d'affiches de Marketable Craftsmanship à traduire** (décision de l'utilisateur du 06/12/2026, qui revient sur celle du 27/11 : les laisser en anglais) : les deux générateurs `TlenoArtUtility_Utility` et `TlenoArtDescription_ArtPoster` (`DefInjected\RulePackDef\RulePacks_ArtNewTleno.xml`, listes `TlenoArt_Ut_*` / `TlenoArt_ArtPoster_*`). Mots, suffixes et jeux de mots anglais : réécrire la grammaire en français (accords, place de l'adjectif) plutôt que traduire mot à mot ; proposer la forme à l'utilisateur avant la traduction complète. Les titres sont figés dans la sauvegarde (titre d'œuvre d'art) : `Priorite-Traductions.ps1` les classe en « Noms et textes générés ».
- **Extracteur, clés Keyed prises pour du texte** : les champs de Fortified lus par `ReadinessUtility.KeyOrText` / `HuntdownDef.TextOrKey` contiennent une clé Keyed (`DMSAC_CompanyRaid`…) ; `FieldUsage.cs` ne les reconnaît pas. Remplis avec la clé elle-même (66 entrées d'Ancient Corps) ; à exclure de l'extraction.
- **Laissés à `TODO` à dessein** (ne pas compter comme dette ; liste lue par `Priorite-Traductions.ps1` : `Inventaire\Textes_gardes.csv`) : noms réels d'Ultimate Colonist Name Generator, 2 entrées sans anglais de Celsius / CorpseInfo, noms inventés des Délaissés et de The Gilded Spiral ; noms propres des fichiers de mots de VFE Classical (noms, villes), VFE Medieval 2 (noms médiévaux et nordiques) et VFE Pirates (noms des Junkers).
- **Textes encore en anglais qui attendent un autre travail** (constat du 03/12, point D ; VTE Variations traduit avec le lot H le 05/12/2026, voir `Dette_historique.md`) :
  - **BioSculptingPlus (`mlie.biosculptingplus`), gardé dans le pack** (décision de l'utilisateur du 25/12/2026) : PR acceptée et publiée le 24/12/2026 (vérifié le 25/12). Le mod couvre 41 textes sur 81 ; les 40 autres sont les cinq cycles sur les quatre capsules de Biosculpter Pod and Neural Supercharger Variations (`syrus.bpansvariations`), traduits dans le pack seulement. Retirer le mod du pack les remettrait en anglais pour qui utilise les deux mods.
  - Psychic Sensitivity Affects Bandwidth (`lomzie.psychicsensitivitybandwidth`, 28/12/2026, signalé en jeu) : trois textes écrits en dur dans la DLL (libellé du réglage, nom de la catégorie, ligne « Psychic sensitivity: x » de la statistique), hors de portée du pack. Dépôt : `github.com/Lomztein/RimWorld-Minimods` (dernier commit : 22/07/2025). Laissé en anglais (décision de l'utilisateur du 29/12/2026) : ni PR, ni patch Harmony.
  - Worksites Expanded (`godsfathermixtape.worksitesexpanded`, 30/11/2026, signalé en jeu) : des textes sont écrits en dur dans `MiningOutpost.dll`, sans clé de traduction ni `Translate()`, et restent en anglais. Exemples : la description de faction des quêtes de sites (`QuestNode_GetMiningFaction`, `storeCorporateDescAs` → `[factionDescriptor]` : « … are widely considered consistently autonomous. They sell information… »), « {0} turrets remaining », « Caravan arrived at {0}… ». Gardé en anglais par décision de l'utilisateur ; signalé à l'auteur le 30/11/2026. Si le mod ajoute des clés, réextraire et traduire.
  - Textes écrits en dur vus en jeu le 29/12/2026 (code décompilé), hors de portée du pack : LandingZone (`wcb.landingzone`), noms des filtres de la palette et des compartiments (`new PaletteFilter("growing_days", "Growing Days", …)`) ; Breeding Ritual, facteur de qualité « Successful breeding: » ; Pawn Editor, « Show filters » ; Space Services, état de la carte « eligible / blocked ».
- **Patchs C# non exécutés par l'extracteur** (Medieval Overhaul `ToggleSettings`, CE, Gulden), listés dans les `report.txt` : leurs textes éventuels restent en anglais.
- **Glittertech Expansion** : 9 libellés de modificateurs de souvenir (`USH_GE.ModExtension_UseModifyCellBill.label`, ex. « amplified mood offset ») restent en anglais, le code s'en sert comme identifiants.

### Images, fichiers de mots, français embarqué

- **Nouvelle image à texte** : scripts de fabrication dans `TextureTextScan\Recomposition\` ; candidats par OCR avec `TextureTextScan\`.
- **`hol.ultcolnames`** (Ultimate Colonist Name Generator) : fichiers de mots non traduits à dessein (noms réels, Conventions §1) ; une réextraction les recrée dans `out\`, les supprimer à nouveau.
- **PR pour les autres mods au français embarqué** : 22 mods de Mlie « passables » relevés le 29/12/2026, reportés par l'utilisateur (`candidat` dans `PR\Suivi_PR.csv`). Pour les autres mods du pack au français incomplet, rien de décidé (relevé : `Inventaire\Find-PRCandidats.ps1` ; pistes du 09/12 dans `Dette_historique.md` §6).
- **Mods hors inventaire au français embarqué** : relevé à refaire de temps en temps (`Inventaire\Find-FrEmbarque.ps1`) ; ajouter les bons au registre. Join Societies & Orders (1 305 entrées, passable) à traduire si le mod entre dans l'inventaire.
- **Registre** : `New-Inventaire.ps1` pourrait signaler (sans écrire) les mods ≥ 95 % absents du registre et les écarts de couverture. En attendant, tenu à la main (`Inventaire\README.md`).

## 5. Relevé et cas gardés

Règles d'`Audit-Dette.ps1`, usage et cas gardés (`Dette_gardes.csv`) : `README.md`, « Relevé de la dette (`Audit-Dette.ps1`) » (déplacé le 09/12/2026).

## 6. Vérifié dans le code

`Conventions.md` §9 (déplacé le 09/12/2026).

## Suivi

Quand un point est repris, le déplacer dans `Dette_historique.md` (« Déjà réappliqué ») avec la date ; une vérification en jeu cochée dans `Verifications_en_jeu.md` va dans son « Historique des vérifications en jeu ». Ajouter au point 1 tout nouvel écart découvert sur l'existant après un changement de règle.
