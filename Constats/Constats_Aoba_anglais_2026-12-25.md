# Constats : famille Aoba, relecture face à l'anglais

État : **clos** (25/12/2026). 213 textes corrigés dans 16 mods. Suite de [`Constats_Aoba_descriptions_2026-12-25.md`](Constats_Aoba_descriptions_2026-12-25.md).

## 1. Bilan

**Relu face à l'anglais, un par un** : les 4 865 textes distincts de plus de 60 caractères ou éléments de listes (descriptions, quêtes, lettres, aides, règles de noms). **Non relu dans cette passe** : les textes courts (libellés, boutons, environ 9 950 couples distincts), sauf quand un texte long y renvoyait ; ils avaient été contrôlés par comparaisons automatiques et lus en grande partie lors de la première relecture.

**La traduction est fidèle dans l'ensemble.** Restent des contresens isolés (§2) et des termes traduits de deux façons (§3) : 184 entrées environ en tout.

Les extraits cités ont été contrôlés automatiquement contre les fichiers. Quand un nombre d'entrées suit la clé, la même correction vaut pour toutes.

## 2. Sens

### Aoba Framework

| Clé | Anglais | Français actuel | Proposition |
|---|---|---|---|
| `FFF.WorldFlight.GroupDesc` | Select several fliers | Sélectionner plusieurs aéronefs dotés | Sélectionner plusieurs porteurs du même équipement de vol (ce sont des personnages, pas des appareils) |
| `FFF.WorldFlight.EntropyGroupDesc` | the fliers' average | moyenne des aéronefs | moyenne des porteurs |
| `FFF_WorldFlightLeaving`, `…Incoming`, `…Active` (3 entrées) | flier | aéronef | en vol, en vol (départ), en vol (arrivée) (officiel : *flying*) |
| `FFF.Recycle.GizmoDesc` | on the spot for materials | démontée sur place | démontée sur place afin de récupérer des matériaux |
| `FFF.Transfer.Clamp.ToggleDesc` | Release it to let the gravship fly | Libérez-le pour qu'il puisse voler seul | Relâchez la pince pour que le vaisseau gravitationnel puisse voler seul |
| `FFF.Strike.Msg.ConfirmedManual` | at the {3} | solutions de tir au {3} | solutions de tir ({3}) (vérifié dans le code : {3} est le nom du bâtiment, d'où « au table de planification ») |

### USAC

| Clé | Anglais | Français actuel | Proposition |
|---|---|---|---|
| `USAC_ArtillerySupport_LetterText` | has answered the assault on your colony | a riposté à l'assaut contre votre colonie | appuie l'assaut contre votre colonie (contresens : l'artillerie tire sur la colonie) |
| `USAC_Gun_TorchwoodRR` | a recoilless weapon system | système d'arme lourd sans recul | système d'arme sans recul (« lourd » est ajouté et contredit la suite : « le garde léger ») |
| `USAC_Culture` | It still eliminates competitors | Elle élimine toujours | Il élimine toujours (sujet : le conglomérat, repris par « ne l'a jamais freiné ») |
| `USAC_Mech_Paraman` | unmanned exoskeleton wingman | équipier inhabité | ailier sans pilote (comme la fiche produit du même mécha) |
| `USAC_OpportunitySite_OutpostRaid … rulesStrings[15]` | Clearance | déblaiement | neutralisation (« nettoyage » est déjà pris par *Cleanup*) |
| `USAC_MilitaryChild04` (3 entrées) | dragoon | dragon | dragoon (terme validé : ce n'est pas l'animal) |

### Cinders

| Clé | Anglais | Français actuel | Proposition |
|---|---|---|---|
| `Cinder_Mech_Tombstone` | performance is difficult to satisfy | performances réelles sont difficiles à garantir | performances réelles laissent à désirer |
| `Cinder_ReserveGrain` | treated as reserve grain | comme un grain de réserve | comme une réserve de vivres |
| `Cinder_WarMachinery` | self disciplined war machine | machine de guerre disciplinée | machine de guerre autonome |
| `Cinder_LeviathanButcher` | large caliber air pointed bullets | balles pointues de gros calibre | balles à pointe creuse de gros calibre (perte de pénétration d'armure annoncée ensuite) |
| `Cinder_Pyroblast` | reinforced automaton | automate renforcé | mécanisme automatique renforcé |
| `Cinder_AntiSlipGripPiece` | anti slip grip blades | lames de prise antidérapantes | plaquettes de poignée antidérapantes |
| `Cinder_UncontrollableTentacleBlade` | waving them randomly | les agiter au hasard | leurs mouvements désordonnés (les tentacules bougent seuls) |
| `Cinder_ErosionGourd` (2 entrées) | to stab enemies | frapper des ennemis au loin | transpercer des ennemis au loin |
| `Cinder_ElectricScythe` | ultrasonic sickle | Une faucille ultrasonique | Une faux ultrasonique (le nom est « faux électrique ») |
| `Cinder_Dragonslayer` | launching tentacle shaped charge bombs inside | en lançant à l'intérieur des charges creuses en forme de tentacule | en y projetant des bombes à charge creuse à tentacules |
| `Cinder_Radiance` | special brakes | freins spéciaux | freins de bouche spéciaux |

### Dead Man's Switch

| Clé | Anglais | Français actuel | Proposition |
|---|---|---|---|
| `DMS_DeviantHunt_AwayText` | alive, {DEVIANT_pronoun} is still wanted | est toujours recherché{DEVIANT_gender ? : e} vivant | tant que {DEVIANT_nameDef} est en vie, les recherches continuent (et non « à capturer vivant ») |
| `DMS_Civilian02` | in their lifetime | de son vivant | au cours de sa vie (le personnage est vivant) |
| `DMS_Drone` | to replenish the platform | pour se réapprovisionner | pour réapprovisionner celle-ci |
| `DMS_Occultech_MainBattle` | serve better as high-performance weapons | pour en faire des armes plus performantes | pour qu'ils servent mieux d'armes à hautes performances |
| `DMS_Lieutenant` | A commissioned officer rank | Un officier commissionné, généralement le plus élevé | Un grade d'officier commissionné, généralement le plus élevé |
| `DMS_WeaponInprint` | is integrated with an adaptive mechanism | est intégré à un mécanisme adaptatif | intègre un mécanisme adaptatif |
| `DMS_VaultStation_ExpiredText`, `…_ClearedText` (2 entrées) | vault access station | station d'accès au caveau | station d'accès au dépôt (nom du site) |
| `DMS_VaultStation_ExpiredLabel`, `…_ClearedLabel` (2 entrées) | Vault station | Station du caveau | Station du dépôt |
| `DMS_VaultStation_ClearedText` | beside the elevator | près de l'ascenseur | près du monte-charge (comme la description du site) |
| `DMS_Arsenal_ClearedText` | bunker seals | Les sceaux des bunkers | Les scellés des bunkers |
| `DMS_ArsenalPatrol_Challenge`, `…_Search` (2 entrées) | bunker seal | sceau d'un bunker | les scellés d'un bunker (accords au pluriel) |
| `DMS_PirateAssembly_EntryCountdownText` | The crew have raised | L'équipage a donné | La bande a donné (des pirates à terre) |
| `DMS_RepairStationSite` | The maintenance bay is sealed | L'atelier de maintenance est scellé | La baie de maintenance est scellée (terme validé) |
| `DMS_OfficerTrainingLetters … rulesStrings[5]`, `[8]` (2 entrées) | promoted from [oldTitle] | promu de [oldTitle] | avec une promotion de [oldTitle] (valable aux deux genres) |

### Autres mods de la série

| Clé | Anglais | Français actuel | Proposition |
|---|---|---|---|
| `DMS.GeneOpWindow.ToleranceTip` | Operations completed on this tower | Les opérations réussies sur cette tour | Les opérations effectuées sur cette tour (vérifié dans le code : un échec compte aussi) |
| `DMS.GeneOpWindow.InfoText` | as this tower completes operations | à mesure que la tour réussit des opérations | à mesure que la tour effectue des opérations (même raison) |
| `DMSSR_GeneExperiments` | Completed operations widen | Les opérations réussies élargissent | Les opérations effectuées élargissent (même raison) |
| `DMS_Mech_Cephalopoda` (2 entrées) | conventional dragoon | dragon classique | dragoon classique |
| `DMSAC_BandNode` | returning a band node to a different mechanitor | rendre un nœud de bande à un autre méchanitor | réaffecter un nœud de bande à un autre méchanitor (*returning* = *retuning* ; verbe officiel) |
| `DMSAC_BandNode` | An array machine processes | Un réseau de machines traite | Une machine en réseau traite |
| `DMSAC_CompanyRaid_Desc` | They are {1} | Ce sont des {1} | Il s'agit de : {1} (vérifié dans le code : {1} est le nom de la compagnie, au singulier) |
| `Warcasket_Tyrant`, `WarcasketHelmet_Tyrant`, `WarcasketShoulders_Tyrant` (6 entrées) | anti-mechanical cluster warcasket | sarcophage de guerre anti-mécanique | sarcophage de guerre destiné à combattre les groupes de mécanoïdes, conçu par… (*mech cluster* officiel) |
| `DMS_Mech_BigSister` | the first choice for performance actors | le premier choix des acteurs de spectacle | le premier choix comme actrices de spectacle |
| `DMST_FleetMission_Strike … rulesStrings[11]` | Shuttle Strike | Frappe héliportée | Frappe par navette |
| `DMST_Flash` | in close engagements | au corps à corps | en combat rapproché (elles tirent ensuite) |
| `DMST_MagierChild04` | offworlder occupation | occupation étrangère | occupation par des forces d'un autre monde |
| `RKCS.HollowSurrender.LaunchDesc` | will withdraw with them | se retirera avec eux | se retirera avec elles |
| `Nibelung_Invisible` | an early-stage sealed technology | une technologie ancienne et scellée | une technologie scellée à un stade précoce |
| `RKCS.ClaimHollowCasket`, `RKCS.ClaimHollowBuilding` (2 entrées) | Claim | Prendre | Revendiquer (bouton officiel du jeu) |
| `RKCS.ClaimHollowCasketDesc`, `RKCS.ClaimHollowBuildingDesc` (2 entrées) | Claim this | Prenez ce | Revendiquez ce |
| `DMSE.Alert.HuntdownThreat.Desc`, `…ThreatCritical.Desc` (2 entrées) | Stele | la Stele | la stèle (terme validé) |
| `DMSE.Alert.HuntdownThreatCritical.Desc` | transfer before it's too late | transférez-vous avant qu'il | partez avant qu'il |
| `DMS_Module_FA47_Helmet`, `DMS_Apparel_FA47_Helmet` (2 entrées) | A complex synthetic caliber sensor module | module de capteurs synthétiques complexes | module complexe de capteurs à ouverture synthétique (coquille de l'anglais : *aperture*, comme le casque PV4) |

## 3. Termes à harmoniser et retouches

Aucun terme nouveau : la proposition reprend une forme validée, officielle ou déjà majoritaire.

| Clé | Anglais | Français actuel | Proposition |
|---|---|---|---|
| `(descriptions)` (53 entrées) | ragoon |  Dragoon | dragoon, en minuscule comme partout ailleurs (glossaire). Décompte automatique, à trier à l'application : noms propres et débuts de phrase gardés |
| `(châssis d'exosuit)` (4 entrées) | core frame | châssis de base | châssis principal (forme déjà employée dans le même mod) |
| `(historiques)` (6 entrées) | frontier project | projet de frontière | projet de colonisation (forme déjà employée dans les autres historiques) |
| `USAC_Product_Bushmaster` (3 entrées) | chain | canon à chaîne | canon-chaîne (comme l'obus et l'arme) |
| `USAC_Product_Omaha` | line charges | lignes de déminage propulsées | charges linéaires propulsées (comme le mécha) |
| `DMSE_NuclearThruster` | nuclear-thermal | nucléaire thermique | nucléothermique (terme validé) |
| `DMS_Synthroid` | Fourth World War | quatrième guerre mondiale | Quatrième Guerre mondiale |
| `DMS_Occultech_RemnantPatterns` | beacons | les phares et les installations | les balises et les installations |
| `DMS_BionicShockRemove` | neuromechanical | bionique neuromécanique | bionique mécanoneuronale (terme validé) |
| `DMS_Mech_Gravekeeper_Velador` | Iguana's machine gun | mitrailleuse de l'Iguana | mitrailleuse de l'iguane |
| `(armes montées)` (2 entrées) | mech soldier | soldats mécaniques | soldats méchas (et « soldats mécha » → « soldats méchas ») |
| `DMS_SubstationCabinet_Wall` | mounted flush against a wall | encastré dans un mur | plaqué contre un mur |
| `DMS_DeviantRefuge_…` (3 entrées) | hunting parties | groupes de traque | groupes de chasseurs (comme l'alerte) |
| `DMSSR_MASH`, `DMSSR_Apparel_MASHBackpack`, `DMSSR_Projectile_MASHPack` (3 entrées) | mech combat squad | escouade de combat mécanoïde | escouade de combat de méchas |
| `…ProtocolResultSkillAll` | mech behavior package | paquet de comportement mécanoïde | paquet de comportement de mécha |
| `DMST_ConstructNoCapacity`, `DMST_BreakLinkDesc` (2 entrées) | this construct | construction | golem (comme les personnages concernés ; accords au masculin) |
| `DMST_FieldManual`, `DMST_Konzentrat`, `DMST_Construct_Gargoyle`, `DMST_MagierBroom`, `DMST_Occultech_ArtificialPsylink` (5 entrées) |  | psychique | « lanceur psychique » → psycho-sensible (terme validé ; « lanceur » seul reste) |
| `RKCS_ControlSpine` | spinal exoskeleton | exosquelette spinal | exosquelette rachidien (comme l'effet du même implant) |
| `FT_ExtractChemFuelByJunks`, `FT_ExtractSteelByJunks`, `…` (8 entrées) | junk | ferraille | rebuts (la pyrolyse porte sur des matériaux combustibles, pas du métal) |
| `FTC_PermanentStructure`, `FTC_PermanentBunker` (2 entrées) | to witness the war of the past | témoignent des guerres passées | contemplent les traces des guerres passées |
| `FTC_PermanentStructure … rulesStrings[8]` | High-density steel reinforced | en acier haute densité | renforcées d'acier haute densité |
| `FTC_TwinMG_Turret`, `FTC_Autocannon_Turret` (2 entrées) | As a turret fortification, the gunner | En tant que tourelle fortifiée, le tireur | C'est une tourelle fortifiée : le tireur |
| `FT_Shell_NuclearWarhead` | unpredictable negative effects | effets imprévisibles | effets néfastes imprévisibles |
| `MF_Module_AmmoBackpack_Heavy` | right shoulder mount | le support droit | le support d'épaule droite |
| `WG_Frame_PilotSchedule` | neither "Pilot" nor "Any" | ni « Pilote » ni « Tout » | ni « Pilote » ni « Temps libre » (nom officiel dans l'emploi du temps) |
| `FFF.Settings.ShowDevCategory.Desc` | god-mode-only | mode divin | mode dieu (officiel) |
| `FFF.Transfer.Console.LaunchDesc` | Begin the launch sequence | Lancer la séquence de lancement | Commencer la séquence de lancement |
| `USAC_Bodybag`, `DMS_ProcessDocumentQuest`, `DMS_DocQuest_ArrivedText1`, `…` (6 entrées) | trade beacon | commerciale | balise de commerce (officiel) |

Perte de mise en forme, sans erreur de texte : dans Synthriada, des descriptions d'implants (`Hetero…`, `SemiAutonomous…`, `Wetware…`) et des copies de descriptions dans les recettes ont perdu leurs sauts de paragraphe. Rétablis (22 textes).

## 4. Tranché par l'utilisateur

| Texte | Question |
|---|---|
| `USAC_Bodybag.helpText` | « Material carrying drug resistance is worth more » est rendu par « résistant aux drogues ». Le sens médical serait « résistance aux médicaments ». Aucune règle de prix sur ce point n'a été trouvée dans les fichiers 1.7 du mod. Retenu : « Le matériel présentant une résistance aux médicaments vaut plus cher. » |

## 5. Vérifié, à ne pas changer

- « canon de précision » (*uranium slug cannon*), « ogive à antimatière » (*antigrain warhead*) : formes officielles.
- « saison » (*quadrum*) et « caisson de stase » (*stasis crypt*) : termes validés.
- « ami de bataille » (*battle friend*) : voulu par l'auteur du mod.
- « console de com » (nom du bâtiment) et « console de communication » (phrases) : les deux sont officiels.

## 6. Suite

Rien ne reste ouvert dans ce constat. *Flier* tranché par l'utilisateur : « porteur » dans les phrases (aussi `FFF.WorldFlight.EntropyCostGroup`), « en vol » pour les trois noms.
