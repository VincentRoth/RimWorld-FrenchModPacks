# Relecture du français embarqué : mods de Mlie visés par une traduction tierce (22/12/2026)

Demande de l'utilisateur : relire le français des mods de Mlie visés par un mod de traduction (toutes versions), sans PR de notre part, pour préparer des PR.

- **Périmètre** : relevé `Inventaire\work\Mlie_cibles_traductions.csv` (traductions installées ou dans le miroir, `Traductions_tierces_cibles.csv`) : 55 mods de Mlie visés, 14 déjà traités par PR, **41 restants**, dont 29 installés (workshop ou miroir) et 12 non installés (voir le complément en fin de constat).
  - Simple FX: Smoke (`owlchemist.simplefx.smoke2`) était compté à tort : son `About.xml` cite « Owlchemist, Mlie » comme auteurs, ce qui vaut pour sa version 1.3/1.4 ; la version actuelle est maintenue par FerrisCG (précision de l'utilisateur, 22/12/2026) ; il n'a de toute façon pas de français. Perspective: Eaves n'a aucun texte à traduire (0 entrée) : écarté. Restent **28 mods**.
  - Aucun n'est dans le pack ni actif.
- **Méthode** :
  - mesure `Inventaire\Test-FrEmbarque.ps1`, sortie `Inventaire\work\fr_embarque\2026-12-22_mlie_cibles` ; traductions tierces mesurées avec `-Ref` (`…_ref_ded` : traductions dédiées, Joedox surtout ; `…_ref_qux`, `…_ref_bobi` : megapacks) ;
  - relecture côte à côte (français du mod, Joedox, Qux) : **lecture intégrale** des 21 petits mods (≈ 650 textes) ; pour les 7 gros (Apex, More Faction Interaction, Reconditioning Pod, Questionable Ethics, Reinforced Mechanoid 2, Show Me Your Hands, SYR Individuality) : 30 textes tirés au hasard chacun, plus les indicateurs ;
  - dépôts : `About.xml` des mods, existence vérifiée (`git ls-remote`) : les 28 ont un dépôt `github.com/emipa606/<Nom>`, branche `main`.
- **Constat général** : le français embarqué n'est **pas** celui de Joedox (5 à 30 % de textes identiques selon le mod, 0 pour Spartan Foundry). C'est pour la plupart une traduction automatique (DeepL ou équivalent) ajoutée par Mlie : contresens typiques (*bill* « facture » / « projet de loi », *Race* « Course », *spawn rates* « taux de reproduction », *Save* « Économiser », *commonality* « points communs »), noms restés en anglais, typographie inégale. Les traductions de Joedox sont souvent meilleures sur les termes (bioréacteur, armure motorisée, sorceleur, capsule) mais plus anciennes (1.3 à 1.5), incomplètes sur le contenu récent et parfois fautives (« esu », « se caisson », « mis en garde par les sorceleurs » pour *worn*). Qux (megapack) est correct mais incomplet.
- Rien n'a été corrigé ni modifié dans le registre : constats seulement, à décider avec l'utilisateur.

## Synthèse

« Embarqué » : couverture du français du mod. « Tierce » : meilleure couverture d'une traduction tierce (J = Joedox ou traduction dédiée, Q = Qux).

| Mod | Textes | Embarqué | Tierce | Registre | Verdict proposé | Points principaux |
|---|---|---|---|---|---|---|
| BioReactor | 49 | 95 % | J 100 % | — | **mauvaise** | `{1_étiquette}` : placeholder traduit (texte cassé en jeu) ; « Informations sur les prêteurs sur gages » pour *Pawn Info* ; « BioReactor » non traduit ; contes (`rulesStrings`) absents |
| Pulsefire Turret | 22 | 100 % | J 100 % | mauvaise | mauvaise | « Tourelle de tir », « Tourelle d'incendie » pour *Pulsefire Turret* ; « Ronde Full Metal Jacket » ; noms et descriptions restés en anglais |
| Recycle This | 25 | 100 % | J 84 % | mauvaise | mauvaise | « Éléments de recyclage » (menu), « Recycler » (métier), « article », « fondeur », « gadget », « Les composants de la boîte de recyclage sont retournés » (contresens) |
| RimQuest | 33 | 100 % | Q 87 % | passable | **mauvaise** | « Setting Quest Giver… » en anglais ; « Réfugié abattu » (*downed* : à terre) ; « Joigneurs de l'hôtellerie » ; « Vérifiez les quêtes {0} » ; dialogue à contresens (« dessine une carte ») |
| [SR] Realistic Ore Generation | 45 | 100 % | J 97 % | passable | **mauvaise** | « Le plan du métro révélé » (*Underground map*) ; « grumeaux », « motte » (*lump*) ; « nombre maximal de messages » (*post count*) ; « distribution de la vanille » |
| Expanded Roofing | 51 | 100 % | J 96 % | passable | **mauvaise** | libellés cassés : « grès toit de pierre épais », « toit en marbre et en pierre épaisse », « vacstone » ; « nacelles » (*drop pods*) ; « Toiture élargie » ; « Supprimer plafonds épais » pour *Expand no thick roof area* |
| Choose Biome Commonality | 11 | 100 % | Q 100 % | mauvaise | mauvaise | « points communs », « communalité » pour *commonality* ; « module » |
| Choose Wild Animal Spawns | 21 | 100 % | Q 100 % | mauvaise | mauvaise | « taux de reproduction » (*spawn rates*), « spawn », « Économiser » (*Save*), « vanille » |
| Choose Wild Plant Spawns | 21 | 100 % | Q 100 % | mauvaise | mauvaise | idem, plus « Change all » non traduit |
| Run and Hide | 4 | 100 % | Q 100 % | mauvaise | mauvaise | « bunker animal spot » ; « bunker » et « abri » mélangés |
| [PS] Reconditioning Pod | 134 | 98 % | J 96 % | passable | **mauvaise** | « A PROPOS DE MAINTENANT ! » ; « Administrer le conditionnel » ; « pod », « module » ; « Revendication pod pour {0} » ; « Prise {0}. » ; *deterioration* rendu « amélioration » (contresens, aussi chez Joedox) |
| More Faction Interaction | 176 | 100 % | J 99 % | mauvaise | mauvaise | « {0} z {1} » ; « ont à peine regardé leurs premières salutations » ; « Intermédiaire entre deux factions » (menu) ; ponctuation « .! », « .. » ; Joedox nettement meilleur (balises de couleur en plus) |
| Questionable Ethics Enhanced | 457 | 98 % | J 96 % | passable | **mauvaise** | « projet de loi » (*bill*), « Course » (*Race*), « vatgrown », « Se reconnecter » (état), « Lit non valide » ; Joedox meilleur sur ces points |
| Show Me Your Hands | 265 | 32 % | Q 30 % | mauvaise | mauvaise | 178 « Weapon hand settings » des patchs de compatibilité non traduits ; « Paramètres de copie », « réglages manuels » (*hand-settings*, contresens) |
| [SYR] Individuality | 131 | 68 % | J 76 % | — | **mauvaise** | 41 descriptions de traits absentes ; « Fonctionnalités romanes » (*romance*), « La communauté des sexualités » (*commonality*), « corps puriste heureux », « Le gène de Vinci » |
| Rimworld: Spartan Foundry | 73 | 65 % | J 65 % | — | **mauvaise** | 25 succès non traduits (aucune des deux) ; libellés à moitié anglais (« casque scout power armor », « ingénieur armure de puissance ») ; Joedox cohérent (« armure motorisée … ») |
| Outer Rim - Tatooine Sandcrawler | 25 | 56 % | J 44 % | — | **passable** | « gratte-sable » ; « roue foulée » (*treaded wheel* : à chenilles) ; parties du corps en majuscule ; formes implicites absentes |
| Centralized Climate Control | 72 | 100 % | J 95 % | passable | passable | « Red Pipe Air » non traduit ; « Transport aérien » (*Air Carrying*) ; « Tuyau d'air recouvert de rouge » ; erreurs de pose à la syntaxe anglaise (« Doit placer … avec les cellules vides ») |
| Crop Rotation | 53 | 94 % | J 88 % | passable | passable | « Si l'on vérifie » (*If checked*, ×2) ; « cultures en feu » (rapport d'activité), « en feu » (gérondif) ; « cellules » ; 3 notes de version non traduites |
| [sd] Luciferium Production | 47 | 100 % | J 100 % | — | **passable** | « fichier brut de Luciferium » (*batch*) ; « laboratoire de drub » ; « Distiller les progrès » ; « huile mécanique » ; « luciferium production » non traduit |
| The Witcher Trials | 56 | 98 % | J 98 % | passable | passable | `labelNoun` en anglais (« TheTrialofGrasses ») ; « Sorciers » et « Sorceleurs » mélangés ; « dans les prairies » (*of the grasses*) ; outils « manche, point, bord » ; « Gestion des épreuves » |
| Recipe icons | 15 | 100 % | Q 100 % | passable | passable | « facture » (*bill*) ; « Exige : » |
| Apex: Rimworld Legends | 195 | 85 % | J 85 % | passable | passable | « Recharger le pistolet-mitrailleur » (*charge SMG*, contresens) ; « stock », « prise » (outils) ; « HMG » ; 28 textes absents (outils) ; Joedox emploie les noms d'Apex (choix différent) |
| [SYR] Metallic Batteries | 20 | 85 % | J 100 % | — | **passable** | « pile argentée » ; « plasteel » dans une description (officiel : plastacier) ; 3 textes absents (batterie en acier de base) |
| Reinforced Mechanoid 2 | 1 171 | 61 % | J 68 % | passable | passable | manques : formes implicites et contenu récent (VFE) ; « sauterelle » / « capteur d'audition » ; échantillon sans contresens grave |
| Live With The Pain | 20 | 100 % | Q 90 % | passable | **bonne (détails)** | « pions », « Journalisation verbeuse », « en cas de réveil récent » |
| New Limbs Needs Training | 13 | 100 % | Q 100 % | passable | **bonne (détails)** | « Efficacité du démarrage des nouveaux membres » ; « module » ; « réinitialiser » en minuscule |
| Spartan Foundry Warcraft | 2 | 100 % | J 100 % | — | **bonne** | rien |

## Pistes, à décider avec l'utilisateur

- **PR** (les 28 ont un dépôt) : par ordre d'intérêt :
  - *mauvaises* à reprendre largement (16) : BioReactor (placeholder cassé : urgent), Pulsefire Turret, Recycle This, RimQuest, Realistic Ore Generation, Expanded Roofing, les trois Choose…, Run and Hide, Reconditioning Pod, More Faction Interaction, Questionable Ethics Enhanced, Show Me Your Hands, SYR Individuality, Spartan Foundry ;
  - *passables* (9) ;
  - *détails* (Live With The Pain, New Limbs Needs Training).
  - Ces 28 mods ne sont pas dans `out\` : il faut d'abord les extraire, reprendre le français du mod (et de Joedox quand il est meilleur, en vérifiant ses termes), puis traduire et corriger, comme pour les lots précédents. Volume ≈ 3 100 textes, dont Reinforced Mechanoid 2 (1 171), Questionable Ethics (457) et Show Me Your Hands (265, surtout la même ligne répétée).
  - Reprendre une traduction de Joedox dans une PR : texte d'un tiers, à citer dans la description de la PR (ou à n'utiliser que comme référence de termes).
- **Registre** : 7 verdicts à revoir et 7 mods à ajouter (verdicts en gras ci-dessus) (BioReactor, Sandcrawler, Spartan Foundry, Luciferium, Spartan Foundry Warcraft, SYR Individuality, SYR Metallic Batteries), une fois validés.
- **Mods non installés** (12) : 9 relus, voir le complément ci-dessous ; 3 écartés.

## Complément : mods non installés, relus via le miroir (22/12/2026)

- **Écartés** : The Old World et Android Tiers TX Series (abandonnés, 1.4 : on ne traite pas les mods arrêtés en 1.5 ou avant, décision de l'utilisateur) ; Shield Generators by Frontier Developments (introuvable sur le Workshop). Restent **9 mods**, tous en 1.7, tous avec un dépôt `github.com/emipa606/<Nom>` (branche `main` ; Rumor Has It : `RoumorHasIt`).
- **Méthode** : mêmes outils, sortie `Inventaire\work\fr_embarque\2026-12-22_mlie_miroir` (traductions tierces : `…_ref`, Qux sauf Rumor Has It : Bobi, et Ranch : Joedox). Relecture des 8 petits mods presque intégrale (tous les textes longs, jusqu'à 60 courts chacun) ; Legacy Ark : 40 textes longs et 60 courts tirés au hasard.

| Mod | Textes | Embarqué | Tierce | Verdict proposé | Points principaux |
|---|---|---|---|---|---|
| Rumor Has It | 145 | 65 % | B 0 % | **mauvaise** | placeholders traduits : `{PAWN_objectif}`, `{PAWN_pronom}` (texte cassé en jeu, trait Trustworthy) ; « Quarrel », « Brawl », « gushing », « Faction Splinter » non traduits ; `rulesStrings` (24) et `labelSocial` (19) absents |
| Fire Warden | 50 | 100 % | Q 94 % | **mauvaise** | « si les micrologiciels répondent » (*FWs*) ; trois noms pour le métier (« agent de sécurité incendie », « SSIAP », « SSIA ») ; « arbre » (*shaft*) ; « donneront la priorité à leur feu alloué pour s'éteindre » ; espaces absents avant « : » |
| Some Things Float | 103 | 83 % | Q 78 % | **mauvaise** | *spawn* rendu « frayer », « se reproduire », « en gestation » ; « {0} s'est envolé » (*floated away*) ; « Nofify » ; `{0}` ajouté dans un titre ; tutoiement mêlé au vouvoiement ; succès absents ; Qux meilleur sur ces points (« {0} a dérivé ») |
| Turn It On and Off - RePowered | 27 | 96 % | Q 44 % | **mauvaise** | « autodafés » pour *autodoors* ; « (besoins {0}) {1} » : unité hors de la parenthèse ; « Inactif (F) » pour (W) ; « électricité économisée » (*saved*) |
| Legacy Ark | 1 569 | 34 % | Q 43 % | **mauvaise** | 1 028 textes absents, surtout noms de mâles, femelles et pluriels des animaux ; « bouche de coton », « tête de cuivre » (serpents) ; « cerfs à fourrure » (*fanged deer*) ; « ankole watusi bull », « jacobs ram » non traduits ; Qux ajoute 502 textes, à vérifier (« water deer » laissé en anglais) |
| Tab-sorting | 106 | 100 % | Q 98 % | **passable** | « étages » pour *floors* (sols), y compris l'onglet ; « Mode déchargé » (*Unloaded mod*) ; « Liste des filtres » (*Filter list*) ; « réutiliser le menu » (*resort*) ; « Commandes » (officiel : Ordres) |
| Suppression | 16 | 93 % | Q 93 % | **passable** | « Seuls les pions à distance sont supprimés » (*suppressed*) ; « Chance de suppression de l'effet de l'humeur » (contresens) ; états « se baisser », « non stabilisé » |
| Export and Import Mod Settings | 20 | 100 % | Q 95 % | **passable** | « Certains continuent ? » : phrase sur le redémarrage perdue ; « paramètres modulaires » ; « J'ai importé… » ; « module » |
| Vanilla Outposts Expanded Expanded: Ranch | 16 | 100 % | J 100 % | **bonne (détails)** | « Taux de faim Importance » ; « nombre de troupeaux » (*herd count* : taille du troupeau) |

- **Bilan** : 5 mauvaises, 3 passables, 1 bonne. Avec les 28 précédents : 37 mods relus, 21 mauvaises, 12 passables, 4 bonnes.
- **PR** : Rumor Has It à traiter en premier avec BioReactor (placeholders cassés). Volume : ≈ 2 050 textes, dont Legacy Ark 1 569 ; les 8 autres font 483 textes.
- **Registre** : voir « Suite donnée ».

## Suite donnée (22/12/2026)

- **PR préparées pour les 33 mods** (21 mauvaises, 12 passables), non envoyées : dépôts dans `D:\Jeux\Rimworld\PR\<dépôt>`, descriptions dans `PR\_PR_descriptions\`, suivi dans `PR\Suivi_PR.csv`, méthode dans `PR\README.md` (« Lot du 22/12/2026 (2) »). 2 270 textes revus, 639 ajoutés. Non testé en jeu.
- Traductions tierces : consultées pour les termes seulement.
- **Termes validés par l'utilisateur le 22/12/2026**, reportés dans `Glossaire.csv`. Changements demandés : « fusil de chasse à levier » (Apex), « cliques » (Rumor Has It), « assistée » gardé quand l'anglais dit *power* (Spartan Foundry, casques compris). *Commando armor* garde « assistée » : « armure de commando » est déjà le nom officiel de *marine armor*.
- **Registre** : verdicts des 37 mods inscrits le 22/12/2026 (accord de l'utilisateur) : 21 mauvaises, 12 passables, 4 bonnes ; 21 lignes mises à jour, 16 ajoutées.
- **Reste ouvert** : envoi des 33 PR (utilisateur) ; script `collection_FrEmbarque.js` régénéré le 22/12 avec les 4 bons (106 mods), à appliquer sur Steam (utilisateur).

## Comparaison avec les traductions tierces (22/12/2026)

- **But** : confirmer les contextes de nos textes (33 mods) et du français embarqué des 4 bons, face à Joedox, Qux et Bobi. Rumor Has It : aucun texte tiers exploitable. LegacyArk : descriptions tierces surtout en anglais.
- **Méthode** : 2 095 écarts mesurés ; tous les textes courts (1 209) et les 235 textes longs les plus éloignés relus ; les cas douteux vérifiés dans les Defs et le code. Les autres textes longs, proches des nôtres, n'ont pas été relus un par un.
- **Corrigé dans `out` et les dépôts PR (7 mods)** : Recycle This, travail « Destroy items » (« détruire », « détruit » : l'anglais dit *recycle* par erreur) ; QEE, `jobString` des organes (« Fait une recette inconnue. ») ; Centralized Climate Control, *Grid Id* (« Identifiant du réseau ») ; SR Realistic Ore Generation, *select area* (« sélectionner une case », case du monde) ; Choose Wild Animal Spawns, *Change all* (« Tout modifier », comme Choose Wild Plant Spawns) ; Suppression, description de la particule (celle de l'état de santé y avait été recopiée) ; LegacyArk, « veaux zébu » (dans `out` seulement).
- **Contextes confirmés par le code** : RecipeIcons « Où … est l'un des suivants : », ordinal de l'exposition annuelle (MFI), durée de culture (QEE), « range » (FireWarden, retour de l'extincteur), surface de toit solaire (Expanded Roofing), quadrum = « saison » (officiel).
- **4 bons** : verdict confirmé, aucun contresens. Détails de style seulement : « verbeuse » (Live With The Pain), « Animaux {0} » (VOEE Ranch).
