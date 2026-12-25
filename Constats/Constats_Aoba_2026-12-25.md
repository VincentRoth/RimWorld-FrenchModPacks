# Constats : famille Aoba (relecture)

État : **clos** (25/12/2026). Tout validé par l'utilisateur et appliqué : 264 entrées dans 16 mods.

## 1. Bilan

51 mods, dont un sans aucun texte (`shadowstars616.dmsac.mobiledragoon.techprintloot`) ; 21 449 entrées contrôlées, variantes comprises. La famille est en bon état : pas de reste d'anglais ou de chinois, pas de texte périmé de sens faux, pas de coquille hors « méchanoïdes ». Les écarts tiennent surtout aux termes traduits de deux façons selon le mod ou le moment.

**Ce qui a été contrôlé partout** : même anglais traduit différemment, restes d'anglais, symboles manquants, majuscules de l'interface, ponctuation, élisions, mots doublés, formes du glossaire, et vocabulaire (les 1 491 mots de la famille absents de nos autres traductions).

**Ce qui a été lu** : presque tous les textes d'interface courts et ceux de Dead Man's Switch, la plupart des libellés, les 144 histoires de personnages et environ 190 autres descriptions prises au hasard sur 1 841. Les descriptions restantes et les longs textes (archives de Control Spine, contrats de l'USAC) n'ont **pas** été relus un par un.

## 2. Erreurs sûres

| Mod | Clé | Anglais | Français actuel | Proposition |
|---|---|---|---|---|
| Dead Man's Switch | `DMS_RiotShotgun…ammos.2.description`, `DMS_Bullet_RiotShotgun_EMP.description`, `DMS_Gun_AutomaticGrenadeLauncher…ammos.1.description`, `DMS_AutomaticGrenadeLauncher…ammos.1.description` | mechanoids | méchanoïdes | mécanoïdes |
| Dead Man's Switch | `Tungsteel.stuffProps.stuffAdjective` | Tungsteel | Tungsteel | acier au tungstène (glossaire, 06/12) |
| Dead Man's Switch | `Polyester`, `Plasfiber`, `DMS_Ceramics` : `stuffAdjective` | Polyester, Plastic fiber, Ceramics | Polyester, Fibre plastique, Céramique | minuscule en tête |
| Expedition | `DMSE_TantastenAlloy.stuffProps.stuffAdjective` | Tantasteel | Tantacier | tantacier |
| USAC | `USAC_Mech_Cobalt`, `Omaha`, `Paraman`, `Rocky` : `.label` | M7, M110, M939, M88 | m7, m110, m939, m88 | M7, M110, M939, M88 |
| USAC | recettes `MakeUSAC_Ammo_*_DU` | (DU) | (UA) | (DU), comme les munitions produites |
| Fortress Industrial | `FT_BillRequires_Mass` | total quality exceeding | quantité totale | masse totale (la clé dit *Mass*, comme dans Fortified Features Framework) |
| Synthriada | `DMS.FieldRepair.DefaultVerb` | Repair | Repair | réparer (casse à vérifier à l'affichage) |
| Synthriada | `DMS.GeneOpWindow.Output` | Output | Puissance | Sortie (fenêtre des gènes, en face d'« Entrée ») |
| Synthriada | `DMS_Facedancer_Paralysis.label` | Facechange paralysis | paralysie faciale | paralysie de changement de visage |
| Synthriada | `DMS_CascadeDock.label` et `labelNoun` | cascade dock | station en cascade | station de réseau en cascade (nom du bâtiment) |
| Control Spine | `RKCS_Hollow…ServiceMan.labelFemale`, `labelFemalePlural` (2 unités) | service man | agente(s) de service | soldate(s) |
| Cinders | `Cinder_Mech_WalkerHellfireATGM…labelNoLocation` (2) | tentacle | Tentacule | tentacule |
| Cinders | munitions « Erosion » (11) | NATO | NATO | OTAN (48 autres textes de la famille) |
| Cinders | `Cinder_CommaEyesLabel`, `Cinder_CommaEyesDesc`, `Cinder_NerfLabel` | vanilla | vanilla | du jeu de base |
| Framework | `FFF.Settings.Features` | Features | Caractéristiques | Fonctionnalités |
| Framework | `FFF.Transfer.Engine.Status.Operational` | Ready | Prêts | Prêt (état d'un moteur, comme « Désactivé » et « En panne ») |
| Expedition | `DMSE.BVR.Settings.InterceptFxDensity2` | High | Élevé | Élevée (suit « Faible », « Moyenne ») |
| Expedition | `DMSE_EarlyFireControlRadar.label` | early fire control radar | radar de conduite de tir ancien | premier radar de conduite de tir (Expedition seul : *legacy* reste « ancienne génération » dans Ballistic) |
| Ancient Corps | `DMSAC_Make_Saray.description` | Gestate | Produire | Produit (comme les autres recettes) |

**Relations** : *goodwill* est validé « relations ». Cinq textes disent « bonne volonté » (`DMS_DeviantExtradition_RewardGoodwill`, `DMS_Occultech_RestrictedText`) ou « bienveillance » (Taktikmagier : `DMST_FleetMissions.description`, `DMST_FleetMissionsSummary`, `DMST_FleetMissionTerms`).

**Majuscules de l'interface** : une dizaine de textes commencent en minuscule alors que l'anglais a une majuscule. Fortress Industrial : `FT_WillReadyAt`, `FT_DisabledUndrafted`. Framework : `FFF.DamageBlocker.Stat.Category`, `FFF.EnvironmentExemption.Label`, `FFF_InternalBattery`, `FFF.MechModification.GizmoLabel`, `FFF.Recycle.Gizmo`, `FFF.Pile.OrderKind.Build`. Control Spine : `RKCS_HollowTribute.label`. Synthriada : `DMS.RemoteControl.Label`. Ceux qui s'insèrent dans une phrase resteraient en minuscule.

**Histoires de personnages** (144 relues) :

| Mod | Clé | Français actuel | Proposition |
|---|---|---|---|
| USAC | `USAC_Military10.description` | ont suffi à [PAWN_objective] garder en vie | ont suffi à {PAWN_gender ? le : la} garder en vie |
| USAC | `USAC_Military11.description` | a fini par [PAWN_objective] pousser | a fini par {PAWN_gender ? le : la} pousser |
| USAC | `USAC_Military12.description` | n'a encore réussi à [PAWN_objective] déloger | n'a encore réussi à {PAWN_gender ? le : la} déloger |
| Cinders | `Cinder_Dying.description` | en essayant de [PAWN_objective] protéger | en essayant de {PAWN_gender ? le : la} protéger |
| Cinders | `Cinder_FleeingEngineer.description` | était ingénieur mécanicien militaire | {PAWN_gender ? ingénieur mécanicien : ingénieure mécanicienne} militaire |
| Cinders | `Cinder_Priest.description` | engagé dans une longue bataille | engagé{PAWN_gender ? : e} |
| Cinders | `Cinder_BreakthroughSoldier.description` | souvent vu lançant | souvent vu{PAWN_gender ? : e} lançant |
| Cinders | `Cinder_ExoskeletonDriver.description` | pour rester conscient | conscient{PAWN_gender ? : e} |
| Cinders | `Cinder_SpecialEngineeringForces.description` | est souvent largué | largué{PAWN_gender ? : e} |
| Dead Man's Switch | `DMS_DeviantAdult06.description` | un{PAWN_gender ? : e} jeune officier prometteur | {PAWN_gender ? un jeune officier prometteur : une jeune officière prometteuse} |
| Dead Man's Switch | `DMS_Civilian11.description` | travaille dans les mines presque toute sa vie | a travaillé dans les mines presque toute sa vie |
| Dead Man's Switch | `DMS_OfficerChild02.description` | a mis sa souplesse au service de messager | a mis son agilité à profit comme {PAWN_gender ? messager : messagère} |
| Dead Man's Switch | `DMS_Officer04.description` | la flotte d'Automatroïdes | la flotte d'automatroïdes |

Avec `[PAWN_objective]`, le jeu écrit « ont suffi à lui garder en vie » : le symbole vaut « lui » ou « elle » (`Conventions.md` §9).

## 3. Même terme, deux traductions

La forme proposée est celle de l'officiel, du glossaire ou de la majorité.

| Anglais | Formes actuelles | Proposition |
|---|---|---|
| autocannon turret | tourelle autocanon ; tourelle à / de canon automatique | tourelle autocanon (officiel) |
| machine gun turret | tourelle à mitrailleuse ; tourelle de mitrailleuse | tourelle à mitrailleuse |
| mech autocannon, mech heavy grenade launcher | canon automatique (de) mécha ; lance-grenades lourd (de) mécha | avec « de » |
| 60mm mortar, 81mm mortar turret | mortier 60 mm ; mortier de 60 mm ; tourelle de mortier 81 mm ; tourelle à mortier de 81 mm | mortier de 60 mm ; tourelle à mortier de 81 mm |
| calibres en mm | « 60 mm » (315 fois), « 60mm » (202 fois) | espace dans le texte ; collé dans les noms de munitions (« 5,56x45mm ») |
| firefoam barrage | barrage anti-incendie ; barrage de mousse anti-incendie | barrage de mousse anti-incendie |
| synthetic rejection | rejet de synthétique ; rejet synthétique | rejet synthétique |
| main battery array | batterie principale ; réseau de batteries principal | batterie principale |
| derelict station | station abandonnée ; station à l'abandon | station abandonnée |
| chemfuel silo | silo de chemfuel ; petit silo à chemfuel | silo à chemfuel |
| Interstellar Industries Complex of Nara | Complexe industriel interstellaire de Nara ; Terminal de Interstellar Industries Complex Nara (2 lettres) | Complexe industriel interstellaire de Nara |
| rock box | boîte à rochers ; lance-rochers | boîte à rochers |
| concrete tile | dalle de béton ; carrelage en béton | à garder : deux sols différents du même mod |

## 4. Termes à trancher

| Anglais | Formes actuelles | Ma proposition |
|---|---|---|
| dead man's switch (dispositif) | dispositif d'homme mort (Framework, glossaire) ; interrupteur d'homme mort (Dead Man's Switch, 3 textes) ; laissé en anglais (recherche de Dead Man's Switch, Synthriada) | « dispositif d'homme mort » partout ; anglais pour le nom du mod et de son onglet seulement |
| credit bond (USAC) | titre de crédit (objet, boutique) ; obligation de crédit (reste de l'interface) | obligation de crédit |
| mining rig (USAC) | plateforme minière (objets, quêtes) ; foreuse minière (conseils, location) | plateforme minière |
| neuroglue | neurocolle (Dead Man's Switch) ; neuroglue (Synthriada, voulu le 09/12) | neurocolle partout : c'est le même objet |
| xeno limb syndrome / alien limb syndrome | syndrome du membre xéno (affection de Dead Man's Switch) ; syndrome du membre étranger (fiche d'info, Synthriada, glossaire) | syndrome du membre étranger |
| wetware | wetware (Dead Man's Switch) ; biologique (Synthriada) ; informatique biologique (Control Spine) | « ordinateur biologique », « biologique » partout |
| LMG (Dead Man's Switch) | FM ; mitrailleuse légère montée ; mitrailleuse (USAC, officiel) | mitrailleuse ; garder « FM Dragoon », validé le 17/11 |
| neural | neuronal (majorité, officiel) ; neural (colonne, prothèse, liaison, mécanoneural) | neuronal, et « mécanoneuronal » |

Point mineur : `USAC_ScenarioDebtStart` écrit « technicien en mécanoïdes » pour *mech* ; les autres textes de l'USAC disent « mécha ».

## 5. Déjà vu, à ne pas changer

- `DMS_Make_BattleFrame.label` : l'anglais dit *Battle Frame*, mais l'unité produite s'appelle *Battle Friend*. « Produire un ami de bataille » suit le glossaire.
- L'audit complet du 25/12 relève une soixantaine de textes de la famille dont l'anglais a été retouché depuis la traduction (orthographe, majuscules, tournures) : aucun effet sur le français. *Armiman*, devenu « Army man » dans une seule entrée, garde son nom.
- `DMS_AMO_Beast.description` : *TODO* dans l'anglais du mod, laissé tel quel.

## 6. Appliqué, précisions

- « Automatroïde » en milieu de phrase : cinq autres textes passés en minuscule avec `DMS_Officer04`.
- *light machine gun* écrit en toutes lettres garde « mitrailleuse légère » (Expedition, véhicules), sauf l'arme montée de l'Iguana.
- Noms de munitions inchangés (« obus de mortier 60 mm (HE) », « 5.56x45mm »).
- `DMS.FieldRepair.DefaultVerb` = « réparer » en minuscule, car il semble s'insérer dans « Prioriser {0} {1} » (déduit des clés voisines, à vérifier en jeu).
- Reste relevé, non corrigé : `RKCS_Hollow…Squad_Sniper.labelFemale` et `labelFemalePlural` (2 unités de Control Spine) disent « tireur d'élite » au féminin, alors que les autres disent « tireuse d'élite ».
