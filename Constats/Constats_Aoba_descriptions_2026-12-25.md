# Constats : famille Aoba, descriptions et textes longs

État : **clos** (25/12/2026). Tout validé par l'utilisateur et appliqué : 221 entrées dans 31 mods, dont 6 hors d'Aoba. Contrôle ajouté à `Audit-Dette.ps1` ; il ne trouve plus aucun cas. Suite de [`Constats_Aoba_2026-12-25.md`](Constats_Aoba_2026-12-25.md).

## 1. Bilan

**Lu en français, en entier** : 3 244 textes, dont les descriptions restantes, les textes de quêtes, les archives de Control Spine et les contrats de l'USAC. **L'anglais n'a pas été relu partout** : il a été consulté pour les textes douteux et pour ceux qu'un contrôle automatique signalait (nombres différents, longueur anormale). Un contresens qui donne une phrase française correcte a donc pu passer.

Résultat : peu d'erreurs. Les plus visibles sont six accords mal assemblés dans les quêtes de Dead Man's Switch (« qu'ille », « lela »). Le même défaut existe dans 13 textes d'autres familles (§5).

## 2. Accords mal assemblés (Dead Man's Switch)

Au féminin, le jeu colle la terminaison derrière le mot masculin entier.

| Clé | Affiché au féminin | Proposition |
|---|---|---|
| `DMS_CourtMartial.questDescriptionRules` | pour qu'ille se présente | `{defendant_gender ? qu'il : qu'elle}` |
| `DMS_DeviantRefuge.questDescriptionRules` | qu'on lela lui rende | `{deviant_gender ? le : la}` |
| `DMS_OfficerTraining.questDescriptionRules` | instructeurrice | `instruct{asker_gender ? eur : rice}` |
| `DMS_OfficerTraining.questDescriptionRules` | l'officierère | `l'offici{asker_gender ? er : ère}` |
| `DMS_OfficerTraining.questDescriptionRules` | saine et saufve | `sau{trainee_gender ? f : ve}` |
| `DMS_SupplyChain.questDescriptionRules` | coordinateurrice | `coordinat{asker_gender ? eur : rice}` |

## 3. Fautes et sens

### Dead Man's Switch

| Clé | Anglais | Français actuel | Proposition |
|---|---|---|---|
| `DMS_Mech_Pioneer.description` | operate independently… it can be used | d'opérer seul… il peut servir | d'opérer seule… elle peut servir (« la variante ») |
| `DMS_Mech_Phalanx.description` | Slower and thinner-skinned… it is designed | Plus lent et moins blindé… il est conçu | Plus lente et moins blindée… elle est conçue (« une unité ») |
| `DMS_BenchesDestroyed.description` | Breaking it down | Le démonter | La démonter (« une rangée ») |
| `DMS_Occultech_MainBattle.description` | approved by… the specification and its technologies | approuvés par | approuvées par |
| `DMS_Occultech_HydraulicFracturing.description` | it keeps drawing | elle continue | le procédé continue (le sujet était « un fluide ») |
| `DMS_OfficerTrainingLetters.rulePack` | (lettre de capture) | Le faire sortir est désormais notre affaire. | Obtenir sa libération est désormais notre affaire. (valable aux deux genres) |
| `DMS_Gun_Vasilek_B.description` | design for rapid fire indirect artillery fire | modèle de tir d'artillerie indirecte à tir rapide | modèle de pièce d'artillerie indirecte à tir rapide |
| `DMS_Shuttle.description` | (navette orbitale) | avion de transport quadrimoteur | appareil de transport quadrimoteur |
| `DMS_DronePlatform.helpText` | platform gizmos… release and retract | les gizmos… libérer et rétracter | les boutons… déployer et rappeler |
| `DMS_SteleKey_ImpactSite.questDescriptionRules` | The Legacy remnants assigned to the site | Les vestiges des Vestiges des pionniers affectés au site | Les Vestiges des pionniers affectés au site |
| `DMS_Legion`, `DMS_Mechlink` : `generalRules` | ancient | antique | ancienne (règle du pack) |
| 9 textes de quêtes d'assaut | Once inside | Une fois entrés, son protocole de surveillance appellera… | Une fois que vous serez entrés, son protocole… |

### Modules de Dead Man's Switch

| Mod | Clé | Anglais | Français actuel | Proposition |
|---|---|---|---|---|
| Expedition | `DMSE_Building_MediumVLS`, `DMSE_Building_MediumSurfaceVLS` | A vertical launch unit… Cannot be built | Une unité… Ne peut pas être construit | construite |
| Expedition | `DMSE_VacuumRoom_Entrance.description` | to avoid accidental vacuum burns | des brûlures dues au vide accidentelles | toute brûlure accidentelle due au vide |
| Expedition | `DMSE_Turret_Squall`, `DMSE_Gun_Squall` | caseless turret | tourelle sans douille | tourelle à munitions sans douille |
| Expedition | `DMSE_Carbohydrate.description` (recherche) | This "turn air into food" technology | Cette technologie « transformer l'air en nourriture » | Cette technologie, qui « transforme l'air en nourriture », |
| Ancient Corps | `DMS_Mech_Pravda.description` | strike… from long distances | frapper de longue distance | frapper à longue distance |
| Ancient Corps | `DMSAC_APS.description` | intercept nearby… projectiles in a short period of time | pour intercepter, en peu de temps, les projectiles lents et explosifs proches | pour intercepter rapidement les projectiles lents et explosifs proches |
| Taktikmagier | `DMST_Construct_Gargoyle.description` | assembled components… It will engage | Des composants assemblés… Elle affronte | Un assemblage de composants animé par… Il affronte |
| Taktikmagier | `DMST_FleetMissions.description` | Declining or failing them | Les refuser ou les échouer | Les refuser ou y échouer |
| Taktikmagier | `DMST_MagierSigil.description` (2) | Does nothing for prisoners, slaves, or under anaesthesia | Sans effet sur les prisonniers, les esclaves ou sous anesthésie | Sans effet sur les prisonniers et les esclaves, ni sous anesthésie |
| Mobile Dragoon | `DMS_Dragoon_Axe.description` | carried as a sidearm (a *Tomahawk* axe) | Il peut donc être porté comme arme de poing. | Il peut donc être porté comme arme secondaire. |
| Synthetic | `DMS_Mech_Armiman.description` | strangely they did not seem to invest it in colonial activities | étrangement elle ne semble pas l'avoir investie dans | étrangement, celle-ci ne semble pas l'avoir employée dans |
| Synthriada | `CompAmmoSwitch.ammos` de cinq armes | kinetic knockback | recul cinétique (se lit comme le recul de l'arme) | repoussement cinétique |

### Autres mods

| Mod | Clé | Anglais | Français actuel | Proposition |
|---|---|---|---|---|
| Control Spine | `RKCS.ArchiveCA014.06.Body`, jour 10 | Researcher R-17… autonomously | Le chercheur… effectuer seule | seul |
| Control Spine | `RKCS.ArchiveCA014.07.Body` | Project: current cycle | Poste : cycle en cours | Période : cycle en cours |
| Control Spine | `RKCS_OpportunitySite_HollowCamp.questDescriptionRules` | one of their facilities | signale qu'une de leurs installations | signale qu'une de ses installations |
| Control Spine | `RKCS_Hollow_DMS_Squad_Sniper`, `RKCS_Hollow_Nibelung_DMS_Squad_Sniper` : `labelFemale`, `labelFemalePlural` | sniper | tireur(s) d'élite | tireuse(s) d'élite |
| USAC | `USAC_OpportunitySite_OutpostRaid.questDescriptionRules` | (désignés comme cible) | ont été jugés comme une cible | ont été désignés comme une cible |
| Cinders | `Cinder_LightBarrel.description` | speeds up firing | accélère efficacement le temps de tir | accélère le tir |
| Cinders | `Cinder_Choke.description` | choke | étranglement de gorge | étrangleur |
| Cinders | `Cinder_ErodedEXOBuliding`, `Cinder_WarAttackerBuliding`, `Cinder_WarSweeperBuliding`, `Cinder_erodedKrepostBuliding` | Requires a mechanitor | Nécessite un méchanitor pour l'activer. | Un méchanitor est nécessaire pour l'activer. |
| Ancient Threat | `warningString` de 10 épaves | It wasn't until an arrow was fired that this tentacle was smashed. | Ce n'est qu'après avoir tiré une flèche que ce tentacule a été brisé / fracassé. | Il a fallu tirer une flèche pour briser ce tentacule. |
| Ancient Threat | `warningString` et `notification` des mêmes épaves | (même anglais) | deux traductions différentes | une seule, la mieux tournée |
| Ancient Threat | `BreadMo_AAT_ThirdTentacle`, `BreadMo_AAT_ResearchUnlocker` | just by looking at it | rien qu'en le regardant ; donne le vertige et la désorientation | rien qu'à le regarder ; donne le vertige et désoriente |
| Ancient Hydroponic | `SurvivalNutrientPack.description` | A synthetic mixture… disgusting | Un mélange… Elle ne pourrit jamais, et elle est absolument répugnante | Il ne pourrit jamais, et il est absolument répugnant |
| Ancient Hydroponic | `HNSprops.description` | The box used to contain… | La caisse qui contenait de la solution nutritive, mais son contenu… | Cette caisse contenait de la solution nutritive, mais son contenu… |
| Ancient Urban Ruins | `AM_SafeHouse.description`, `AM_SafeHouse.scenario.description` | rimworld | ce monde rim | ce monde périphérique (glossaire) |
| Ancient Urban Ruins | `AM_BigSurgicalBag.description` | larger than… can be used more times | Un ensemble… Plus grande… elle sert | Plus grand… il sert |
| Citadel | `FTC_AntiTank_Turret`, `FTC_Batterey_Turret` | As a… fortification, the gunner could | En tant que fortification…, le tireur peut | Comme il s'agit d'une fortification…, le tireur peut |
| Citadel | `FTC_Wall_Howitzer.description` | As a turret fortification, the gunner could | En tant que tourelle fortifiée, le tireur peut | Comme il s'agit d'une tourelle fortifiée, le tireur peut |
| Fortress Industrial | `FT_AutoCannon.description` | its barrels (single barrel) | à un seul tube… remettre ses canons en état | remettre son canon en état |
| Nuclear Dawn | `FTND_NukeLauncher.description` | a massive Fortified | un énorme Fortified | une énorme cible fortifiée |
| Framework | `FFF.FieldLaunchSite.SpawnedLetter` | {3} tiles {2} of {1} | à {3} cases au {2} de {1} (« au est ») | à {3} cases de {1}, direction {2} (comme `DMSE.EarlyLaunchSite.SpawnedLetter`) |
| Framework | `FFF.Flight.Impact.Confirm` | By activating the hard impact protocol, the fusion core will | En activant le protocole…, le cœur délivrera | Une fois le protocole d'impact violent activé, le cœur délivrera |
| Loadout Cabinet | `MF_Building_LoadoutCabinet.description` | vanilla payload shelf (celle d'Exosuit Framework) | l'étagère de charge utile du jeu de base | l'étagère de charge utile d'origine |
| Archotech Eidolon | `AE_Module.description` | Constructed from… its inner workings remain | Construit… et alimenté…, son fonctionnement interne reste | Il est construit… et alimenté… ; son fonctionnement interne reste |

## 4. À harmoniser (à ton choix)

| Point | Aujourd'hui | Proposition |
|---|---|---|
| *nutrient cream / ointment* (Ancient Hydroponic) | « crème nutritive » (quête et site), « pommade nutritive » (2 distributeurs) | « pâte nutritive » partout, terme du jeu |
| *Colonial Fleet* | « Flotte coloniale » dans 15 textes (14 de Synthriada, 1 de Dead Man's Switch), minuscule dans les autres | « flotte coloniale » partout |
| *Lantern Fleet* | « Flotte des lanternes » (Cinders, 2), « Flotte de la Lanterne » (Synthriada, glossaire) | « Flotte de la Lanterne » |
| *World War III* | « Troisième Guerre mondiale » (4), « troisième guerre mondiale » (6) | « Troisième Guerre mondiale » |
| *Cold War* | « Guerre froide » (2), « guerre froide » (2) | « guerre froide » |
| *nuclear thermal* (Expedition) | « nucléaires thermiques » (2), « nucléothermiques » (13) | « nucléothermiques » |
| *turbofan* (Expedition) | « turbosoufflante » (4), « turboréacteur à double flux » (2) | « turbosoufflante » |
| « Automatroïde » en milieu de phrase | majuscule dans 6 textes (Officer04, 2 de Upgrades, 3 de Control Spine) | minuscule ; la règle de nom de brigade garde la sienne |
| « centurion », « tyran » (Warcasket) | minuscule dans les textes du Centurion, majuscule dans ceux du Tyran | majuscule dans les descriptions |
| « Cyclope » (PV-8) | Dead Man's Switch dit « Cyclope », Mobile Dragoon garde « Zyklop » pour le même engin ; les deux mods diffèrent aussi en anglais | « Zyklop » (`DMS_Platoon_MD`, `RKCS_PandoraPack`) |

**Présentation seule** : 38 descriptions commencent en minuscule, comme en anglais (19 dans Mechanitor Exosuit, 10 dans Ancient Corps, 9 ailleurs). Proposition : majuscule en tête. Une dizaine de descriptions sans point final, comme en anglais : proposition, ajouter le point.

## 5. Même défaut d'accord hors d'Aoba

Trouvé en cherchant le défaut du §2 dans toutes les traductions : 13 textes.

| Mod | Clé | Affiché au féminin | Proposition |
|---|---|---|---|
| Alpha Memes | `AM_InsectoidBurial`, `AM_PastedFuneral`, `AM_DreadnoughtCryptoFuneral` : `extraTextPawnDeathLetter` | qu'ille | qu'elle |
| Alpha Memes | `AM_OcularTrees_TreesDesired.stages.no_ocular_trees.description` | nerveuxse | nerveuse |
| Alpha Memes | `AM_UnforgettableFlagellation.stages.exemplary_flagellation.description` | fierère | fière |
| Alpha Memes | `GR_ExtractorFuneralOutcome.modExtensions.0.bestOutcomeDesc` | a-t-ilelle | a-t-elle |
| Romance on the Rim | `RotR_ACAcceptedMood_Parent.stages.our_family_grows`, `RotR_DMABetrothedMood.stages.prideful_marriage`, `RotR_DMABetrothedMood.stages.marriage_duty` | fiere | fière |
| VE Backstories | `VBE_GardenCurator.description` | jardinierère | jardinière |
| VQE Ancients, VQE Deadlife | `VQE_SilenceStudy25.description`, `VQE_TheGeneral.description` | muete | muette |
| VQE Cryptoforge | `VQE_LegendaryBlacksmithAdulthood.description` | derniere | dernière |

Proposition jointe : ajouter ce contrôle à `Audit-Dette.ps1`, qui ne le voit pas aujourd'hui.

## 6. Vérifié et gardé

- *Exostrider* = « exoplanétaire » : terme officiel de Biotech, inscrit au glossaire le 06/12.
- `[asker_pronoun]` en début de phrase (`RKCS_OpportunitySite_HollowCamp`) : le jeu met lui-même la majuscule (`Conventions.md` §7).
- `AM_LevelSchedule` parle d'étages alors que l'anglais n'en dit rien : gardé, le nom de l'onglet vise bien les étages.
- « flotte de colonisation » (Taktikmagier, combinaison d'équipage) : l'anglais dit *Colonization Fleet*.
- Nombres différents de l'anglais : tous écrits en lettres ou en chiffres romains, aucune erreur.

## 7. Radar *early* et *legacy*

`DMSE_EarlyFireControlRadar` (Expedition : *early fire control radar* ; Ballistic : *legacy fire-control radar*) = « radar de conduite de tir rudimentaire » dans les deux mods, choix de l'utilisateur : « premier radar », posé au constat précédent, se lisait comme « le premier construit ». Deux descriptions de recherche alignées (`DMSE_RadarBasis`). *Legacy* reste « ancienne génération » ailleurs.
