# Constats : textes de defs recopiés d'un autre mod (25/12/2026)

Suite de [`Constats_mots_recopies_2026-12-25.md`](Constats_mots_recopies_2026-12-25.md). Relecture des entrées DefInjected remplies par `--fill-tm` depuis un autre mod : 13627 valeurs (éléments de liste compris), 4 733 paires distinctes anglais / français, toutes lues. Les cas douteux ont été vérifiés avec les champs voisins de la def et l'officiel.

**Clos : tout validé et appliqué le 25/12/2026.** 693 entrées, dont 332 recopiées ; les autres portent le même défaut dans `out` et sont proposées en même temps. Liste complète : [`Constats_textes_recopies_defs_2026-12-25.csv`](Constats_textes_recopies_defs_2026-12-25.csv).

## 1. Contresens et textes faux (50)

| Anglais | Actuel | Proposé | Mod, clé | Raison |
|---|---|---|---|---|
| A cylindrical barrel reserved for iron ore to save space. Can hold up to 5 stacks of iron ore. Items stored… | Un tonneau cylindrique réservé au cuir pour gagner de la place. Contient jusqu'à 5 piles de cuir. Les objet… | **Un tonneau cylindrique réservé au minerai de fer pour gagner de la place. Contient jusqu'à 5 piles de miner…** | `accurex.medievalempireoverhaul` `Lootable_BarrelIronOre.description` | texte du tonneau de cuir |
| TODO | Un fusil monté sur exosquelette. | **TODO** | `tot.celetech.mkiii` `CMCBioBase.description` | l'anglais est « TODO » (oubli de l'auteur) ; texte d'un autre objet copié |
| vault | voltige | **chambre forte** | `scorpio.voefactory` `Scorpio_Outpost_Vault.label` | avant-poste qui garde des trésors |
| handle | manche | **dressage** | `mazo.schedules` `Mazo_Handle.label` | tâche de l'emploi du temps |
| clean | propre | **nettoyage** | `mazo.schedules` `Mazo_Clean.label` | tâche de l'emploi du temps |
| field hand | main de champ | **ouvrier agricole** | `psychofit.stridesskillsoverhaul` `Stride_Plants_10.label` | objectif : récolter 300 plantes |
| digger | fouisseur | **mineur** | `psychofit.stridesskillsoverhaul` `Stride_Mining_10.label` | objectif de minage, avant « tunnelier » |
| exhaust | épuisement | **échappement** | `vanillaexpanded.vfepropsanddecor` `VFEPD_Exhaust.label` | sortie de fumées |
| oats | avoine Reins | **avoine** | `vanillaexpanded.vfepropsanddecor` `VFEPD_Oats.label` | reste d'un autre texte |
| clean | propre | **nettoyer** | `vanillaexpanded.vfepropsanddecor` `VFEPD_CleanEffect.label` | effet décoratif, comme « peindre » |
| drill | foreuse | **forer** | `vanillaexpanded.vfepropsanddecor` `VFEPD_DrillEffect.label` | effet décoratif ; la description dit « Forer » |
| dusk | crépus | **crépuscule** | `vanillaexpanded.vhe` `VHE_Dusk.label` | coiffure |
| twisted | difforme | **torsadé** | `vanillaexpanded.vhe` `VHE_Twisted.label` | coiffure |
| major | majeur | **commandant** | `vanillaexpanded.vhe` `VHE_Major.label` | coiffure, avec « caporal » et « général » |
| Clean | propre | **nettoyage** | `vpe.hydromancer.sentinel` `VPE_CleanSTNL.label` | capacité |
| painting | peint | **peinture** | `tleno.marketablecraftsmanship` `Tleno_ArtPainting.label` | objet d'art |
| Cadet | Élève officière | **Cadet** | `vanillaexpanded.vanillabackstoriesexpanded` `VBE_ReluctantCadet.titleShort` | titre long : « Cadet réticent » |
| Cadet | Élève officière | **Cadette** | `vanillaexpanded.vanillabackstoriesexpanded` `VBE_ReluctantCadet.titleShortFemale` | titre long : « Cadette réticente » |
| Paramedic | médiktoïde | **ambulancière** | `vanillaexpanded.vanillabackstoriesexpanded` `VBE_TraineeCombatMedic.titleShortFemale` | masculin : « ambulancier » |
| Engineer | Ingénieur | **Conducteur** | `vanillaexpanded.vanillabackstoriesexpanded` `VBE_TrainDriver.titleShort` | titre long : « Conducteur de train » (engineer = mécanicien de train) |
| Engineer | Ingénieur | **Conductrice** | `vanillaexpanded.vanillabackstoriesexpanded` `VBE_TrainDriver.titleShortFemale` | idem |
| gatherer | collectrice | **cueilleuse** | `zylle.childboodbackstories` `ZCB_Gatherer.titleFemale` | masculin : « cueilleur » |
| gatherer | collectrice | **cueilleuse** | `zylle.childboodbackstories` `ZCB_Gatherer.titleShortFemale` | masculin : « cueilleur » |
| member | colon | **membre** | `oskarpotocki.vfe.classical` `VFEC_Plebeian.labelMale` | libellé de base : « membre » |
| member | colon | **membre** | `oskarpotocki.vfe.classical` `VFEC_Plebeian.labelFemale` | libellé de base : « membre » |
| member | colons | **membres** | `oskarpotocki.vfe.classical` `VFEC_Plebeian.labelPlural` | idem |
| member | colons | **membres** | `oskarpotocki.vfe.classical` `VFEC_Plebeian.labelMalePlural` | idem |
| member | colons | **membres** | `oskarpotocki.vfe.classical` `VFEC_Plebeian.labelFemalePlural` | idem |
| full | pleine | **comblé{PAWN_gender ? : e}** | `vanillaexpanded.vmemese` `VME_NeedSweets.stages.full.label` | palier avant « totalement comblé » |
| full | pleine | **totale** | `odysseypatch.1trickpwnyta` `VacuumIntensity.scoreStages.full.label` | intensité du vide |
| none | aucun | **aucune** | `odysseypatch.1trickpwnyta` `VacuumIntensity.scoreStages.none.label` | intensité du vide |
| none | aucun | **aucune** | `vanillaexpanded.skills` `None.label` | passion |
| pregnant | enceinte | **gestante** | `fluffy.animaltab` `Filter_Pregnant.label` | filtre des animaux ; terme officiel |
| Clear | effacer | **transparent** | `nightmare.aquariums` `Clear.label` | fond d'aquarium |
| fly | vol | **voler** | `vanillaexpanded.vanillaaspirationsexpanded` `VAspirE_Winged.label` | aspiration, à l'infinitif comme les autres |
| shutdown | arrêt | **éteindre** | `vanillaquestsexpanded.dronefactory` `VQE_ShutdownDrone.verb` | verbe ; libellé « éteindre des drones » |
| tailor | raccommoder | **coudre à** | `dankpyon.medieval.overhaul` `DankPyon_DoBillsMakeApparel.verb` | verbe ; libellé « coudre des vêtements » |
| smith | synthétiser à | **forger à** | `salvador143.mthings.geysers` `MThingsGeysers_DoBillsSmithy.verb` | forge |
| quill | plume | **piquant** | `sarg.alphaimplants` `AI_Quill.label` | projectile ; la capacité dit « piquants » |
| quill | plume | **piquant** | `vanillaexpanded.vgeneticse` `RB_Quill.label` | projectile ; la capacité dit « piquants » |
| quill | plume | **piquant** | `sarg.alphaanimals` `AA_Quill.label` | projectile ; la capacité dit « piquants » |
| rot | pourri | **pourriture** | `zipender.shadowslavepsycasts` `SSP_Decay.label` | nom de la blessure |
| rot | pourri | **pourriture** | `zipender.shadowslavepsycasts` `SSP_RotWound.label` | nom de la blessure |
| rolling block rifle | fusil à bloc tombant | **fusil à bloc pivotant** | `vanillaexpanded.vweft` `VWEFT_Gun_RollingBlockRifle.label` | « tombant » = falling block, autre mécanisme |
| rolling block rifle | fusil à bloc tombant | **fusil à bloc pivotant** | `vanillaexpanded.vweft` `VWEFT_Gun_RollingBlockRifle.verbs.Verb_Shoot.label` | « tombant » = falling block, autre mécanisme |
| rolling block rifle bullet | balle de fusil à bloc tombant | **balle de fusil à bloc pivotant** | `vanillaexpanded.vweft` `VWEFT_Bullet_RollingBlockRifle.label` | « tombant » = falling block, autre mécanisme |
| rolling block rifle | fusil à bloc tombant | **fusil à bloc pivotant** | `ferny.progressionarsenal` `Ferny_RollingBlockRifle.label` | idem |
| trousers | pantalon de costume | **pantalon** | `dankpyon.medieval.overhaul` `DankPyon_Apparel_Trousers.label` | vêtement médiéval |
| naturalist | naturiste | **naturaliste** | `vanillaquestsexpanded.generator` `VQE_Technophobia.symbolPacks.1.adjective` | mème technophobe ; terme officiel d'idéologie |
| naturalist | naturiste | **naturaliste** | `vanillaquestsexpanded.generator` `VQE_Technophobia.symbolPacks.1.member` | mème technophobe ; terme officiel d'idéologie |

## 2. Termes et tournures (21)

| Anglais | Actuel | Proposé | Mod, clé | Raison |
|---|---|---|---|---|
| This may be the Rim, but I expected better than this trash! | On est peut-être sur le monde rim, mais je m'attendais à mieux que ce ramassis d'ordures ! | **On est peut-être dans la Bordure, mais je m'attendais à mieux que ce ramassis d'ordures !** | `biomesteam.biomesfossils` `BMT_VisitedMuseum.stages.awful_museum.description` | terme validé : the Rim = la Bordure |
| Spectacular and wonderful in every way, this museum is a wonder of the Rim! | Spectaculaire et merveilleux à tous points de vue, ce musée est une merveille du monde rim ! | **Spectaculaire et merveilleux à tous points de vue, ce musée est une merveille de la Bordure !** | `biomesteam.biomesfossils` `BMT_VisitedMuseum.stages.wondrously_impressive_museum.description` | terme validé : the Rim = la Bordure |
| One of the most well-known dinosaurs to even the least educated on the Rim, Triceratops had a large neck fr… | L'un des dinosaures les plus connus, même des moins instruits du monde rim, le tricératops avait une grande… | **L'un des dinosaures les plus connus, même des moins instruits de la Bordure, le tricératops avait une grand…** | `biomesteam.biomesfossils` `BMT_SkeleMedTriceratops.description` | terme validé : the Rim = la Bordure |
| One of the most well-known dinosaurs to even the least educated on the Rim, Triceratops had a large neck fr… | L'un des dinosaures les plus connus, même des moins instruits du monde rim, le tricératops avait une grande… | **L'un des dinosaures les plus connus, même des moins instruits de la Bordure, le tricératops avait une grand…** | `biomesteam.biomesprehistoric` `BMT_Triceratops.description` | terme validé : the Rim = la Bordure |
| ruined mutagen inhibitor core | noyau inhibiteur mutagène détruit | **noyau inhibiteur de mutagène détruit** | `vanillaquestsexpanded.ancients` `VQEA_RuinedMutagenInhibitorCore.label` | il inhibe le mutagène |
| mutagen inhibitor core | noyau inhibiteur mutagène | **noyau inhibiteur de mutagène** | `vanillaquestsexpanded.ancients` `VQEA_MutagenInhibitorCore.label` | il inhibe le mutagène |
| A massive containment engine built around a tri-core genoquench reactor and layered inhibition plates desig… | Un énorme moteur de confinement, bâti autour d'un réacteur génoextincteur à trois cœurs et de plaques d'inh… | **Un énorme moteur de confinement, bâti autour d'un réacteur génoextincteur à trois cœurs et de plaques d'inh…** | `vanillaquestsexpanded.ancients` `VQEA_MutagenInhibitorCore.description` | il inhibe le mutagène |
| A research facility containing a mutagen inhibitor core. | Un centre de recherche qui contient un noyau inhibiteur mutagène. | **Un centre de recherche qui contient un noyau inhibiteur de mutagène.** | `vanillaquestsexpanded.ancients` `VQEA_InhibitorResearchLabSite.description` | il inhibe le mutagène |
| mutagen inhibitor core | noyau inhibiteur mutagène | **noyau inhibiteur de mutagène** | `vanillaexpanded.vfepropsanddecor` `VFEPD_MutagenInhibitorCore.label` | il inhibe le mutagène |
| An old and inactive mutagen inhibitor core. | Un vieux noyau inhibiteur mutagène hors service. | **Un vieux noyau inhibiteur de mutagène hors service.** | `vanillaexpanded.vfepropsanddecor` `VFEPD_MutagenInhibitorCore.description` | il inhibe le mutagène |
| ruined mutagen inhibitor core | noyau inhibiteur mutagène détruit | **noyau inhibiteur de mutagène détruit** | `vanillaexpanded.vfepropsanddecor` `VFEPD_RuinedMutagenInhibitorCore.label` | il inhibe le mutagène |
| A ruined mutagen inhibitor core | Un noyau inhibiteur mutagène détruit. | **Un noyau inhibiteur de mutagène détruit.** | `vanillaexpanded.vfepropsanddecor` `VFEPD_RuinedMutagenInhibitorCore.description` | il inhibe le mutagène |
| red wooden | en bois rouge | **bois rouge** | `sarg.alphaanimals` `GU_RedWood.stuffProps.stuffAdjective` | officiel *wooden* = « bois » |
| red wooden | en bois rouge | **bois rouge** | `sarg.alphamemes` `GU_RedWood.stuffProps.stuffAdjective` | officiel *wooden* = « bois » |
| red wooden | en bois rouge | **bois rouge** | `sarg.alphabiomes` `GU_RedWood.stuffProps.stuffAdjective` | officiel *wooden* = « bois » |
| charge blaster | blaster lourd | **blaster à impulsion** | `vanillaexpanded.vwe` `VWE_Gun_ChargeLMG.label` | « blaster lourd » est le nom officiel de l'autre arme (*heavy charge blaster*) |
| charge blaster | blaster lourd | **blaster à impulsion** | `vanillaexpanded.vwe` `VWE_Gun_ChargeLMG.verbs.Verb_Shoot.label` | « blaster lourd » est le nom officiel de l'autre arme (*heavy charge blaster*) |
| charge blaster | blaster lourd | **blaster à impulsion** | `vanillaexpanded.vwe` `VWE_Gun_ChargeLMG_Unique.comps.CompUniqueWeapon.namerLabels.0` | « blaster lourd » est le nom officiel de l'autre arme (*heavy charge blaster*) |
| unique charge blaster | blaster lourd unique | **blaster à impulsion unique** | `vanillaexpanded.vwe` `VWE_Gun_ChargeLMG_Unique.label` | idem |
| charge blaster shot | charge de blaster lourd | **charge de blaster à impulsion** | `vanillaexpanded.vwe` `VWE_Bullet_ChargeLMG.label` | idem |
| LMG | FM | **mitrailleuse** | `ferny.progressionarsenal` `Ferny_LMG.label` | recherches voisines : « mitrailleuse ionique », « de fortune » |

## 3. Accord des paliers d'affection (303)

Le jeu affiche « nom (palier) ». Règle proposée : accorder l'adjectif du palier avec le nom de l'affection. L'officiel le fait le plus souvent, pas toujours.

| Nom | Actuel → proposé |
|---|---|
| douleur psychique | mineur → **mineure**, modéré → **modérée**, majeur → **majeure** |
| impulsion pure | mineur → **mineure**, majeur → **majeure** |
| psychose d'avant-garde | initial → **initiale**, modéré → **modérée** |
| lame de mante Arasaka supplémentaire (gauche) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| lame de mante Arasaka supplémentaire (droite) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| vision noire | initial → **initiale** |
| main verte avancée supplémentaire (gauche) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| main verte avancée supplémentaire (droite) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| griffe énergétique supplémentaire (gauche) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| griffe énergétique supplémentaire (droite) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| main verte supplémentaire (gauche) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| main verte supplémentaire (droite) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| griffe broyeuse de nerfs supplémentaire (gauche) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| griffe broyeuse de nerfs supplémentaire (droite) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| griffe au venin de résurrection supplémentaire (gauche) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| griffe au venin de résurrection supplémentaire (droite) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| boucle de rétroaction de douleur psychique | très léger → **très légère**, léger → **légère**, modéré → **modérée** |
| autodestruction | mineur → **mineure** |
| accumulation toxique | initial → **initiale**, mineur → **mineure**, modéré → **modérée** |
| pétrification | initial → **initiale** |
| dégâts toxiques | initial (caché) → **initials (cachés)**, initial → **initials**, mineur → **mineurs**, modéré → **modérés**, grave → **graves**, extrême → **extrêmes** |
| dégâts d'étouffement | initial (caché) → **initials (cachés)**, initial → **initials**, mineur → **mineurs**, modéré → **modérés**, grave → **graves**, extrême → **extrêmes** |
| détonation soudaine | initial (caché) → **initiale (cachée)** |
| nécrose musculaire | initial → **initiale** |
| tuberculose animale | initial → **initiale** |
| paralysie | initial → **initiale**, mineur → **mineure**, modéré → **modérée** |
| implantation d'essaimling | mineur → **mineure**, majeur → **majeure** |
| infection fongique virulente | mineur → **mineure**, majeur → **majeure** |
| implantation parasitaire | mineur → **mineure**, majeur → **majeure** |
| folie psychique | majeur → **majeure**, mineur → **mineure** |
| peste zombie | mineur → **mineure**, majeur → **majeure** |
| allergie | mineur → **mineure**, majeur → **majeure** |
| allergie aggravée | mineur → **mineure**, majeur → **majeure** |
| paralysie neurotoxique | initial → **initiale** |
| parasites intestinaux ravageurs | mineur → **mineurs**, majeur → **majeurs**, extrême → **extrêmes** |
| abasie virale | mineur → **mineure**, majeur → **majeure** |
| gangrène bactérienne | mineur → **mineure**, majeur → **majeure** |
| défaillance IA mineure | mineur → **mineure**, majeur → **majeure** |
| défaillance IA majeure | mineur → **mineure**, majeur → **majeure** |
| défaillance IA critique | mineur → **mineure**, majeur → **majeure** |
| infestation d'exovers | mineur → **mineure** |
| toxigrippe | majeur → **majeure**, initial → **initiale** |
| maladie du soleil | initial → **initiale**, mineur → **mineure**, modéré → **modérée** |
| syndrome d'hémocollapse | avancée → **avancé** |
| perte de neutro | mineur → **mineure**, modéré → **modérée** |
| congélation | mineur → **mineure** |
| surchauffe | initial → **initiale**, mineur → **mineure** |
| infection génétique | mineur → **mineure**, majeur → **majeure** |
| hibernation hypothermique | initial → **initiale** |
| cryostase | initial → **initiale** |
| hyperoxie | initial → **initiale**, léger → **légère**, modéré → **modérée** |
| régénération par la pollution | mineur → **mineure**, modéré → **modérée** |
| rage de la pollution | mineur → **mineure**, modéré → **modérée** |
| nourriture par la pollution | mineur → **mineure**, modéré → **modérée** |
| cognition par la pollution | mineur → **mineure**, modéré → **modérée** |
| insensibilité par la pollution | mineur → **mineure**, modéré → **modérée** |
| productivité par la pollution | mineur → **mineure**, modéré → **modérée** |
| psy-sensibilité par la pollution | mineur → **mineure**, modéré → **modérée** |
| fertilité par la pollution | mineur → **mineure**, modéré → **modérée** |
| précision par la pollution | mineur → **mineure**, modéré → **modérée** |
| hypoxie | initial → **initiale**, léger → **légère**, modéré → **modérée** |
| lésions cérébrales | mineur → **mineures**, majeur → **majeures**, extrême → **extrêmes** |
| main bionique avancée supplémentaire (gauche) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| main bionique avancée supplémentaire (droite) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| lame de coude bionique avancée supplémentaire (gauche) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| lame de coude bionique avancée supplémentaire (droite) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| main griffue bionique avancée supplémentaire (gauche) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| main griffue bionique avancée supplémentaire (droite) | encombrant → **encombrante**, gênant → **gênante**, acclimaté → **acclimatée**, maîtrisé → **maîtrisée** |
| malnutrition | mineur → **mineure**, modéré → **modérée** |
| archoprophylactique anti-inflammatoire | permanent → **permanente** |
| mécanites déchiqueteuses | mineur → **mineures**, majeur → **majeures**, extrême → **extrêmes** |
| tissage de chair | très légère → **très léger** |
| hallucinations de psilocap | mineur → **mineures**, modéré → **modérées**, extrême → **extrêmes** |
| neutralisation (coup retenu) | insignifiant → **insignifiante**, léger → **légère**, modéré → **modérée** |
| connexion au Gauranlen | mineur → **mineure** |
| oripathie | initial → **initiale** |
| oripathie curable | initial → **initiale** |
| infection oripathique hyperlétale | initial → **initiale** |
| archites de soufre | initial → **initials**, moyen → **moyens**, critique → **critiques** |
| archites volatils | initial → **initials**, modéré → **modérés**, extrême → **extrêmes**, critique → **critiques** |
| influence de la spirale | léger → **légère**, modéré → **modérée** |
| tentacules incontrôlables | actif → **actifs** |
| écailles d'obsidienne | affaibli → **affaiblies** |
| pétrification sanguine | mineur → **mineure**, modéré → **modérée** |
| infection à la scaria | mineur → **mineure**, majeur → **majeure** |
| douleurs de croissance | légère → **légères** |
| contrecoup désagréable | légère → **léger**, forte → **fort** |
| intoxication | mineur → **mineure**, majeur → **majeure** |
| résistance du vin de baies de cendre | puissant → **puissante** |
| fièvre cendreuse | initial → **initiale**, mineur → **mineure**, modéré → **modérée** |
| gelure mystique | mineur → **mineure**, modéré → **modérée**, majeur → **majeure** |
| mutavariole | mineur → **mineure**, majeur → **majeure** |
| infestation de mégaphorides | mineur → **mineure**, majeur → **majeure** |
| bave cimentante | initial → **initiale**, mineur → **mineure**, modéré → **modérée** |
| douleurs chroniques | mineur → **mineures**, modéré → **modérées**, sévère → **sévères**, majeur → **majeures** |
| chair à spores | mineur → **mineure**, majeur → **majeure** |
| accumulation de spores | initial → **initiale**, mineur → **mineure**, modéré → **modérée** |
| spores de champignon-crâne | initial → **initiales**, mineur → **mineures**, modéré → **modérées**, grave → **graves**, extrême → **extrêmes** |
| fumée de chapeau-éclat | mineur → **mineure**, modéré → **modérée** |
| faiblesse arcanique | affaibli → **affaiblie** |
| malédiction arcanique | modéré → **modérée** |
| clarté | actif → **active** |
| fatigue de guérison magique | léger → **légère**, modéré → **modérée** |
| réparation magique | actif → **active**, amélioré → **améliorée** |

## 4. Accord des préceptes (87)

Le jeu affiche « sujet : précepte ». Règle déjà validée le 01/12/2026 pour Alpha Memes (« niveau accordé au sujet », *abhorrent* = « exécré ») ; Vanilla Ideology Expanded - Memes and Structures et d'autres ne la suivent pas. Vanilla Vehicles Expanded reste au masculin (décision du 28/11/2026).

| Nom | Actuel → proposé |
|---|---|
| pollution | préféré → **préférée**, méprisé → **méprisée** |
| certitude | accru → **accrue** |
| vitesse de méditation | accru → **accrue**, réduit → **réduite** |
| vitesse d'élagage | réduit → **réduite**, accru → **accrue** |
| infrastructures | requis → **requises** |
| camaraderie | respecté → **respectée** |
| grossesse | abject → **exécrée** |
| armes autonomes | méprisé → **méprisées**, accepté → **acceptées**, exaltante → **exaltantes** |
| échecs génétiques | accepté → **acceptés** |
| hybrides humanoïdes | interdite → **interdits**, accepté → **acceptés** |
| détente | exécré → **exécrée**, désapprouvé → **désapprouvée** |
| violence | exécré (strict) → **exécrée (strict)**, désapprouvé → **désapprouvée**, abject → **exécrée** |
| alcool | désirée → **désiré** |
| apostasie | accepté → **acceptée** |
| aurore | méprisé → **méprisée** |
| efficacité de l'automatisation | accru → **accrue** |
| vitesse de lecture | accru → **accrue** |
| qualité d'artisanat | accru → **accrue** |
| travail bête | exaltante → **exaltant** |
| éclipse | méprisé → **méprisée** |
| aînés | méprisé → **méprisés**, respecté → **respectés** |
| feu | désirée → **désiré** |
| lutte anti-incendie | abject → **exécrée**, préféré → **préférée** |
| champignon | indifférente → **indifférent** |
| maladie | préféré → **préférée**, indifférent → **indifférente** |
| gelée d'insecte | méprisé → **méprisée** |
| viande d'insecte | abject → **exécrée** |
| insectoïdes | exaltante → **exaltants**, méprisé → **méprisés** |
| déchets | préféré → **préférés** |
| vêtements en cuir | abject → **exécrés** |
| bases permanentes | méprisé → **méprisées**, désirée → **désirées** |
| énergie | préféré → **préférée** |
| recrutement | interdite → **interdit** |
| en recrutement | interdite → **interdit** |
| cicatrices | honorable → **honorables** |
| esclavage | interdite → **interdit** |
| vêtements d'un mort | indifférente → **indifférents**, désapprouvé → **désapprouvés**, abject → **exécrés** |
| vêtements en lambeaux | indifférente → **indifférents**, désapprouvé → **désapprouvés**, abject → **exécrés** |
| qualité des soins | accru → **accrue** |
| prix commerciaux | améliorée → **améliorés** |
| voyage | désirée → **désiré** |
| recharge des licences | accru → **accrue** |
| royauté | respecté → **respectée** |
| élevage | déconseillée → **déconseillé** |
| vitesse d'écriture | accru → **accrue** |
| bibliothèque | requis → **requise** |
| mécanoïdes | exaltante → **exaltants**, méprisé → **méprisés** |
| opérations militaires | vénéré → **vénérées**, abject → **exécrées** |
| technologie scellée | vénéré → **vénérée**, interdit → **interdite** |
| vie synthétique | vénéré → **vénérée**, abject → **exécrée** |
| androïdes | respecté → **respectés**, méprisé → **méprisés** |
| générateurs ARC | exaltante → **exaltants**, abject → **exécrés** |
| vaccination | requis → **requise**, accepté → **acceptée**, indifférent → **indifférente**, désapprouvé → **désapprouvée**, interdit → **interdite** |
| divorce | interdite → **interdit**, abject → **exécré** |
| rejet de déchets toxiques | abject → **exécré** |
| mariage | abject → **exécré** |
| tuer par le feu | abject → **exécré** |
| pillage | abject → **exécré** |

## 5. Messages de décès (141)

Accord au genre du colon, comme la majorité de nos messages (`Conventions.md` §6). L'officiel est partagé.

| Actuel | Proposé | Entrées |
|---|---|---:|
| {0} est mort dans une explosion. | {0} est mort{PAWN_gender ? : e} dans une explosion. | 43 |
| {0} a été mordu à mort. | {0} a été mordu{PAWN_gender ? : e} à mort. | 36 |
| {0} a été abattu. | {0} a été abattu{PAWN_gender ? : e}. | 22 |
| {0} a été touché à mort. | {0} a été touché{PAWN_gender ? : e} à mort. | 11 |
| {0} a été tué. | {0} a été tué{PAWN_gender ? : e}. | 3 |
| {0} a été tué par balle. | {0} a été tué{PAWN_gender ? : e} par balle. | 3 |
| {0} est mort écrasé. | {0} est mort{PAWN_gender ? : e} écrasé{PAWN_gender ? : e}. | 3 |
| {0} a été poignardé à mort. | {0} a été poignardé{PAWN_gender ? : e} à mort. | 2 |
| {0} a été déchiqueté. | {0} a été déchiqueté{PAWN_gender ? : e}. | 1 |
| {0} a été écrasé à mort. | {0} a été écrasé{PAWN_gender ? : e} à mort. | 1 |
| {0} a été tué par une charge de démolition. | {0} a été tué{PAWN_gender ? : e} par une charge de démolition. | 1 |
| {0} a été tué par des infrasons. | {0} a été tué{PAWN_gender ? : e} par des infrasons. | 1 |
| {0} a été déchiqueté par un jet de charge creuse. | {0} a été déchiqueté{PAWN_gender ? : e} par un jet de charge creuse. | 1 |
| {0} a été endommagé jusqu'à la destruction. | {0} a été endommagé{PAWN_gender ? : e} jusqu'à la destruction. | 1 |
| {0} est mort brûlé. | {0} est mort{PAWN_gender ? : e} brûlé{PAWN_gender ? : e}. | 1 |
| {0} est mort d'une rétroaction psychique. | {0} est mort{PAWN_gender ? : e} d'une rétroaction psychique. | 1 |
| {0} est mort d'une surcharge psychique. | {0} est mort{PAWN_gender ? : e} d'une surcharge psychique. | 1 |
| {0} a été tailladé à mort par des dégâts réels. | {0} a été tailladé{PAWN_gender ? : e} à mort par des dégâts réels. | 1 |
| {0} a été tailladé à mort par des dégâts d'Arts. | {0} a été tailladé{PAWN_gender ? : e} à mort par des dégâts d'Arts. | 1 |
| {0} est mort électrocuté. | {0} est mort{PAWN_gender ? : e} électrocuté{PAWN_gender ? : e}. | 1 |
| {0} a été tué par un tir de canon à bobines. | {0} a été tué{PAWN_gender ? : e} par un tir de canon à bobines. | 1 |
| {0} a été sacrifié au dieu machine Zir. | {0} a été sacrifié{PAWN_gender ? : e} au dieu machine Zir. | 1 |
| {0} a été brûlé à mort par un rayon pulsé. | {0} a été brûlé{PAWN_gender ? : e} à mort par un rayon pulsé. | 1 |
| {0} a été exécuté par électrocution. | {0} a été exécuté{PAWN_gender ? : e} par électrocution. | 1 |
| {0} a été tué par une vibration sonique. | {0} a été tué{PAWN_gender ? : e} par une vibration sonique. | 1 |
| {0} est mort dans une explosion supercombinée. | {0} est mort{PAWN_gender ? : e} dans une explosion supercombinée. | 1 |

## 6. Titres féminins des histoires (70)

Le titre court féminin répète le masculin alors que le titre long est le plus souvent accordé (« Chasseuse de primes » / « chasseur »). Onze titres longs restés au masculin sont accordés aussi.

| Actuel | Proposé | Entrées |
|---|---|---:|
| chasseur | chasseuse | 9 |
| Fermier | Fermière | 5 |
| Ingénieur | Ingénieure | 4 |
| soldat | soldate | 4 |
| infirmier | infirmière | 4 |
| Mécanicien | Mécanicienne | 3 |
| Chercheur | Chercheuse | 3 |
| Docteur | Docteure | 3 |
| commandant | commandante | 3 |
| gardien | gardienne | 3 |
| ingénieur | ingénieure | 3 |
| général | générale | 3 |
| Mineur | Mineuse | 2 |
| guérisseur | guérisseuse | 2 |
| collecteur | collectrice | 2 |
| cadet | cadette | 2 |
| tireur | tireuse | 2 |
| bombardier | bombardière | 1 |
| patient | patiente | 1 |
| aventurier | aventurière | 1 |
| Fermier colonial | Fermière coloniale | 1 |
| Mécanicien colonial | Mécanicienne coloniale | 1 |
| Mineur colonial | Mineuse coloniale | 1 |
| Xénochercheur | Xénochercheuse | 1 |
| Médecin itinérant | Médecin itinérante | 1 |
| Ingénieur automatroïde | Ingénieure automatroïde | 1 |
| collecteur de ressources | collectrice de ressources | 1 |
| médecin militaire retraité | médecin militaire retraitée | 1 |
| général retraité | générale retraitée | 1 |
| jeune aventurier | jeune aventurière | 1 |

## 7. Résultats de rituel (21)

*Terrible* est « Épouvantable » dans la majorité des rituels officiels ; « Glorieuse » est seul au féminin à côté de « Bon » et « Terne ».

| Actuel | Proposé | Entrées |
|---|---|---:|
| Désastreux | Épouvantable | 17 |
| Glorieuse | Glorieux | 4 |

## 8. Relu et gardé

- *Blink* « clignement » : terme validé (A RimWorld of Magic). *Subpersona core* « sous-noyau » : validé.
- *Naturalist* « naturiste » pour le gène de Charmweavers et l'envie qui en dépend : ils décrivent la peau découverte.
- *Beamed to death* « touché à mort », *emptying* « vide », *painting* « peint » (gérondif de tâche) : textes officiels.
- *Dropship* « capsule de largage » (Memes et Props and Decor) : cohérent entre les deux mods.

## 9. Limites

- Contrôle du sens et de l'accord d'après les textes, sans vérification en jeu.
- L'accord des paliers ne traite que les paliers d'un seul adjectif, avec ou sans « très » ou « (caché) ».
