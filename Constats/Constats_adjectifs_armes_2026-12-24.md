# Adjectifs des armes uniques dans les mods (24/12/2026)

**État : clos le 24/12/2026. Validé par l’utilisateur, appliqué dans `out\`. 5 000 tirages avec le code de langue du jeu (59 armes, 266 traits) : aucun adjectif de mod mal accordé.**

Le jeu compose le nom d'une arme unique avec un nom (« amante », « carabine », « croc ») et un adjectif tiré de `WeaponTraitDef.traitAdjectives`. Il ne connaît pas le genre du nom : un adjectif accordé au masculin est faux une fois sur deux (« Amante dentelé », « Veuve pluvieux », vus en jeu), et un nom isolé se lit mal (« Croc argent »). Comme dans la PR 630, on emploie donc une forme qui convient aux deux genres : un complément (« à dentelures ») ou un adjectif identique au masculin et au féminin (« rapide »).

361 entrées à changer sur 639. Une même paire peut servir à plusieurs traits ; elle n'apparaît qu'une fois par mod.

Les mots déjà employés par la PR 630 sont repris (« de précision », « à tête chercheuse », « broie-tout », « moche »…).

## `vanillaexpanded.vwe` (176)

| Anglais | Actuel | Proposé | Traits |
|---|---|---|---|
| absolute | absolu | du zéro absolu | CryptoRounds |
| accelerated | accéléré | à accélération | Ultracoils |
| accursed | maudit | de malédiction | VoidInscriptions |
| acid-needle | aiguille acide | à aiguilles acides | AcidInjectorFlechettes |
| akimbo | akimbo | à double poigne | Akimbo |
| ancient | ancien | d'un autre âge | AncientTrait |
| arcing | arqué | à tir courbe | HighAngleDraw |
| balding | élimé | à rayures effacées | WornRifling |
| ballista | baliste | de baliste | SiegeAssembly |
| barbed | barbelé | à barbelures | BarbedHeads |
| bashing | cogneur | de matraquage | WeightedStock |
| bio-flare | biofusée | à biofusée | UnderbarrelFlarestriker |
| bipod | bipied | à bipied | Bipod |
| blasting | dynamiteur | à dynamite | BlastTips |
| blunt | émoussé | à pointe émoussée | BluntHeads, TrainingConversion |
| blur | éclair | de l'éclair | SlipString |
| booming | tonitruant | à détonation | BlastTips |
| bulky | volumineux | de gros gabarit | HeavyScrap |
| buntline | Buntline | à canon Buntline | BuntlineBarrel |
| burning | brûlant | de braise | PitchSoakedTips |
| canted | décalé | à visée décalée | CantedIronSights |
| capacitor | condensateur | à condensateur | HyperCapacitor |
| carbine | carabine | façon carabine | BuntlineBarrel |
| charged | chargé | sous tension | AccelerationRail |
| club-stock | crosse-massue | à crosse-massue | WeightedStock |
| cobbled | bricolé | de bric et de broc | MakeshiftTrait |
| compensated | compensé | à compensateur | PortedBarrel |
| controlled | maîtrisé | à cadence maîtrisée | FireSelector |
| cooled | refroidi | à refroidissement | CryptoCoatedRails, WaterCooled |
| correcting | correcteur | à correction de tir | VectorCompensator |
| cruel | cruel | sans pitié | BarbedHeads |
| crumbling | délabré | en ruine | AncientTrait |
| crushing | écrasant | d'écrasement | ThumpRetrofit |
| crypto | cryo | cryogénique | CryptoRounds |
| custom-trigger | détente sur mesure | à détente sur mesure | MatchTrigger |
| cycled | cyclé | à cycle de refroidissement | CryptoCoatedRails |
| deadly | mortel | mortifère | LuckyShots |
| defaced | défiguré | à insigne effacé | DeserterMarkings |
| defensive | défensif | de défense | Bipod |
| deserter | déserteur | de déserteur | DeserterMarkings |
| disciplined | discipliné | de discipline | FireSelector |
| disruptor | disruptif | à disruption | UnderbarrelFlarestriker |
| dissolving | dissolvant | à dissolution | AcidInjectorFlechettes |
| door-kicker | enfonceur de portes | à enfoncer les portes | UnderbarrelShotgun |
| drilled | percé | à trous percés | SkeletonizedFrame |
| dual | double | en double | Akimbo |
| duo | duo | en duo | TwinNock |
| dusting | saupoudreur | à poudre fine | SnakeShotLoads |
| entrenched | retranché | de tranchée | Bipod |
| explosive | explosif | à explosifs | BlastTips |
| extended | allongé | à canon allongé | BuntlineBarrel |
| fast-cycle | cycle rapide | à cycle rapide | StraightPullAction |
| fiery | ardent | de feu | PitchSoakedTips |
| finite | fini | en fin de vie | AncientTrait |
| fixed-zoom | zoom fixe | à zoom fixe | FixedTeleLens |
| flaring | éclairant | à fusée éclairante | UnderbarrelFlarestriker |
| fletcher | fléchetteur | à fléchettes | AcidInjectorFlechettes |
| flooding | déferlant | de déluge | SaturationFeed |
| freezing | congélation | de congélation | CryptoRounds |
| frosty | givré | de givre | CryptoCoatedRails |
| gas-cooled | refroidi au gaz | à refroidissement au gaz | PortedBarrel |
| gauss | gauss | à effet Gauss | Ultracoils |
| glowing | luisant | à lueur | IlluminatedSights |
| gritty | graveleux | à gravillons | GritClogged |
| guided | guidé | à guidage | VectorCompensator |
| hair-trigger | détente sensible | à détente sensible | MatchTrigger |
| hard-draw | dur à bander | à bandage dur | HighTensionLimbs |
| harmless | inoffensif | sans danger | TrainingConversion |
| haunted | hanté | à fantômes | GrimNotches |
| heavy | lourd | poids lourd | HighTensionLimbs, BluntHeads, SiegeAssembly, WaterCooled, ThumpRetrofit, HeavyScrap, WeightedStock |
| hinged | articulé | à charnière | TopBreakAction |
| hollow | creux | à structure creuse | SkeletonizedFrame |
| hunting | chasseur | de chasse | WhisperFletching |
| hyper | hyper | en surrégime | HyperCapacitor |
| illuminated | éclairé | à éclairage | IlluminatedSights |
| illuminating | éclairant | d'éclairage | UnderbarrelFlarestriker |
| indirect | indirect | à tir indirect | HighAngleDraw |
| injecting | injecteur | à injection | AcidInjectorFlechettes |
| jacketed | chemisé | à chemise d'eau | WaterCooled |
| jagged | dentelé | à dentelures | BarbedHeads |
| jammed | enrayé | à mécanisme grippé | GritClogged |
| jamming | enrayé | à enrayement | Janky |
| janky | bancal | de guingois | Janky |
| jury-rigged | rafistolé | de rafistolage | MakeshiftTrait |
| leaden | plombé | de plomb | HeavyScrap |
| lightened | allégé | à structure allégée | SkeletonizedFrame |
| lobbing | plongeant | à tir plongeant | HighAngleDraw |
| long-barrel | canon long | à canon long | BuntlineBarrel |
| loved | adoré | de cœur | ComfortGrip |
| lucky | chanceux | porte-bonheur | LuckyShots |
| maddening | affolant | de folie | VoidInscriptions |
| marked | marqué | à marques | GrimNotches |
| marksman | sniper | de tireur d'élite | FireSelector |
| mounted | monté | sur support | Bipod |
| notched | entaillé | à encoches | GrimNotches |
| observatory | observatoire | d'observatoire | FixedTeleLens |
| old | vieux | hors d'âge | WornRifling |
| owl-feather | plume de chouette | à plumes de chouette | WhisperFletching |
| paired | appairé | en paire | Akimbo |
| patched | rapiécé | à rapiéçages | HeavyScrap |
| piercing | perçant | perce-cuirasse | Ultracoils |
| preserving | conservateur | de conservation | CryptoRounds |
| pulse | impulsion | à impulsion | AccelerationRail |
| rail | rail | à rail | Ultracoils |
| rail-assist | assisté par rail | à assistance par rail | HyperCapacitor |
| rail-assisted | assisté par rail | à assistance par rail | AccelerationRail |
| raining | pluvieux | de pluie | SaturationFeed |
| rapid-bolt | culasse rapide | à culasse rapide | StraightPullAction |
| rapid-cycle | cycle rapide | à cycle rapide | ShortStrokePiston |
| rattle | crotale | à cliquetis | Janky |
| reassuring | rassurant | de confiance | ComfortGrip |
| reinforced | renforcé | à renforts | WeightedStock |
| relic | relique | de musée | AncientTrait |
| responsive | réactif | à réponse rapide | ShortStrokePiston |
| retrofitted | modernisé | de seconde génération | AccelerationRail |
| sandy | ensablé | de sable | GritClogged |
| saturation | saturant | à saturation | SaturationFeed |
| scattering | dispersant | à dispersion | SnakeShotLoads |
| scorched | roussi | aux traces de brûlé | PitchSoakedTips |
| scrap | rixe | de ferraille | MakeshiftTrait, HeavyScrap |
| seeking | chercheur | à tête chercheuse | VectorCompensator |
| short-stroke | course courte | à course courte | ShortStrokePiston |
| silent | silencieux | du silence | WhisperFletching |
| skeletonized | ajouré | à carcasse ajourée | SkeletonizedFrame |
| skirmish | escarmouche | d'escarmouche | ShortStrokePiston, CantedIronSights |
| skirmisher | tirailleur | de tirailleur | QuickDrawString, StraightPullAction |
| slip | glissant | à glissement | SlipString |
| sluggish | lent | à manœuvre lente | SiegeAssembly |
| smart | intelligent | à puce intelligente | VectorCompensator |
| smashing | fracassant | à fracasser | BluntHeads |
| snapping | claquant | à claquement sec | TopBreakAction |
| speed-draw | tir express | à dégaine éclair | SlipString |
| stasis | stase | de stase | CryptoRounds |
| sticky | collant | de crasse | GritClogged |
| stolen | volé | de contrebande | DeserterMarkings |
| storm | tempête | de tempête | SaturationFeed |
| storming | déchaîné | d'orage | RecoilOpMechanism |
| stunning | stupéfiant | à étourdir | BluntHeads |
| stuttering | saccadé | à tir saccadé | Janky |
| sustained | soutenu | à tir soutenu | WaterCooled |
| swift | vif | véloce | SlipString |
| tallying | compteur | à décompte | GrimNotches |
| tarred | goudronné | au goudron | PitchSoakedTips |
| tearing | déchirant | de déchirement | BarbedHeads |
| tensioned | tendu | à haute tension | HighTensionLimbs |
| thumping | cogneur | de pilonnage | BluntHeads, ThumpRetrofit |
| titan | titan | de titan | SiegeAssembly |
| tuned | réglé | à réglage fin | LuckyShots, MatchTrigger |
| twin | jumeau | en tandem | TwinNock, Akimbo |
| underslung | sous-canon | à canon inférieur | UnderbarrelShotgun |
| uranium | Uranium | à l'uranium | UraniumSlug |
| vectoring | vectoriel | à vecteurs | VectorCompensator |
| vented | ventilé | à ventilation | CryptoCoatedRails, PortedBarrel |
| vicious | vicieux | à coups bas | LuckyShots |
| volatile | lunatique | à explosion soudaine | BlastTips |
| volley | volée | à volées | QuickDrawString, TwinNock |
| weighted | lesté | à lest | WeightedStock |
| whiskered | feutré | à pas feutrés | WhisperFletching |
| whispering | murmurant | à murmures | VoidInscriptions |
| worn | usé | à canon usé | WornRifling |

## `sarg.alphaarmoury` (85)

| Anglais | Actuel | Proposé | Traits |
|---|---|---|---|
| abominationhungry | avide d'abominations | à appétit d'abominations | AnomalyKiller |
| acid spraying | pulvérisateur d'acide | à jet d'acide | AcidSprayer |
| adrenal | surrénal | à adrénaline | AdrenalRush |
| barbed | barbelé | à barbelures | Flechettes |
| barricade deploying | déployeur de barricade | à barricade | BarricadeDeployer |
| bubbly | pétillant | à bulles | BubbleBurster |
| bugbane | fléau des insectes | anti-insectes | InsectKiller |
| burning | brûlant | de braise | Flamethrower |
| buzzing | bourdonnant | à bourdonnement | BeeBeeGun |
| caltrop launching | lance-chausse-trapes | à chausse-trapes | Caltrops |
| cold | froid | de froid | Cryo |
| compact | compact | de format réduit | Flechettes |
| concealing | dissimulateur | de dissimulation | InvisibilityField |
| corroded | corrodé | de corrosion | ToxinTuned |
| corrosive | corrosif | à corrosion | Corrosive, AcidLauncher |
| cryo | cryo | cryogénique | Cryo, FrostRepeater |
| deadlife | résurrection | de résurrection | DeadlifeLauncher |
| dehydrating | déshydratant | à déshydratation | DehydratorGrenades |
| detonating | détonant | à détonateur | Detonation, MiniRocket |
| eldritchbreaking | briseur d'indicible | brise-indicible | AnomalyKiller |
| explosive | explosif | à explosifs | MiniRocket |
| extinguishing | extincteur | anti-incendie | FirefoamLauncher |
| faulty | défectueux | à défauts | RadiantCore |
| fertilizing | fertilisant | à engrais | FertilizerCanisters |
| fiery | ardent | de feu | Flamethrower |
| flamethrower | lance-flammes | à lance-flammes | Flamethrower |
| flaming | flamboyant | en flammes | Flamethrower |
| flaring | éclairant | à fusée éclairante | FlareLauncher |
| flux-charged | chargé de flux | à charge de flux | Flux |
| focused | concentré | de concentration | SharpshootersFocus |
| freezing | congélation | de congélation | Cryo |
| gauss | gauss | à effet Gauss | CoilLance |
| healing | guérisseur | de guérison | HealingMinigun |
| hellish | infernal | de l'enfer | HellsphereLauncher |
| hivecleaving | fendeur de ruches | fend-ruches | InsectKiller |
| holy | sacré | à Saintes Grenades | HolyLauncher |
| immobilizing | immobilisant | d'immobilisation | NetGun |
| insectbreaking | briseur d'insectes | brise-insectes | InsectKiller |
| laser | laser | à laser | Laser |
| lifesteal | vampirisme | vampirique | Lifesteal |
| loving | câlin | de tendresse | Orgasmatron |
| melting | fondant | à fusion | FleshMelter |
| mine launching | lance-mines | à lance-mines | MineDeployer |
| needle-like | acéré | à aiguilles | Flechettes |
| net launching | lance-filet | à lance-filet | NetGun |
| oversized | surdimensionné | hors norme | Oversized |
| paralyzing | paralysant | de paralysie | NeedleProjectiles |
| pestilent | pestilentiel | de pestilence | ToxinTuned |
| piercing | perçant | perce-cuirasse | Sonic |
| potato | pomme de terre | à patates | PotatoCannon |
| pressurized | pressurisé | sous pression | VacuumSealed |
| radiant | radieux | de lumière | RadiantCore |
| radioactive | radioactif | à radiations | RadiantCore |
| reinforced | renforcé | à renforts | ReinforcedFrame |
| repairing | répare | de réparation | RepairGun |
| resilient | résilient | à toute épreuve | PsychicResilience |
| resonant | résonant | de résonance | Sonic |
| reverberant | réverbérant | à réverbération | Sonic |
| rot | pourri | de pourriture | RotstinkLauncher |
| satiating | rassasiant | de satiété | Satiating |
| serrated | dentelé | à dentelures | Flechettes |
| shattering | fragmentant | à fragmentation | ShatterRounds, ShatterPellets |
| shielded | protégé | à bouclier | ShieldLauncher |
| shrapnel | fragments | à shrapnel | ShrapnelLauncher |
| shriek-loaded | hurleur | à hurlements | Sonic |
| skip | téléporteur | à téléportation | SelfSkipField, SkipField |
| slashing | tranchant | à tranchant | Chakram |
| spiking | hérissé | à pointes | NerveSpiker |
| splitting | dédoublant | à dédoublement | Splitting |
| sunforged | forgé par le soleil | du soleil | SunburstCore |
| superheated | surchauffé | en surchauffe | PlasmaCannon |
| swarming | grouillant | en essaim | SwarmLauncher |
| tainted | souillé | de souillure | ToxinTuned |
| target marking | marqueur de cible | à marquage de cible | TargetLocator |
| tesla | tesla | de Tesla | Tesla |
| tox | tox | au gaz tox | ToxLauncher |
| toxic spraying | pulvérisateur de toxines | à jet de toxines | ToxicSprayer |
| undersized | sous-dimensionné | de poche | Undersized |
| void-hardened | durci au vide | à trempe du vide | VacuumSealed |
| voidtouched | touché par le néant | du néant | AnomalyKiller |

## `breadmo.cinders` (45)

| Anglais | Actuel | Proposé | Traits |
|---|---|---|---|
| accurate | précis | de précision | PolymerPointer, Choke, ImprovedSights, PrecisionSights |
| awkward | malcommode | peu maniable | Cumbersome |
| beautiful | beau | magnifique | Ornamental |
| bright | éclat | de lumière vive | Radiance |
| bulky | volumineux | de gros gabarit | Cumbersome |
| crude | grossier | rudimentaire | Ugly |
| cumbersome | encombrant | malcommode | Cumbersome |
| customized | personnalisé | à poignée personnalisée | AntiSlipGripPiece, TacticalFrontGrip |
| Demolished | démolisseur | de démolition | BatteringRam |
| destructive | destructeur | de destruction | BatteringRam |
| divisive | diviseur | de discorde | MultiHeadedRounds |
| drug-cannon | canon de drogue | à drogue | StrongCharge |
| elegant | élégant | de belle facture | Ornamental |
| erosive | érosif | à érosion | ErosionRounds, ErosionMedication |
| grinder | broyeur | broie-tout | HollowPointRounds |
| heavy-duty | renforcé | robuste | HeavyAmmunition |
| imprecise | inexact | à visée approximative | ShoddySights |
| inaccurate | imprécis | peu fiable | ShoddySights |
| light | léger | de faible poids | LightBarrel, LightStock, ImprovedLoadingSystem, Lightweight |
| meatrip | écorcheur | arrache-chair | HollowPointRounds |
| monstrous | monstrueux | difforme | Ugly |
| nimble | vif | agile | QuickMagazine |
| ornamental | ornemental | d'ornement | Ornamental |
| precise | exact | infaillible | PolymerPointer, Choke, ImprovedSights |
| pyroblast | pyroexplosion | à pyroexplosion | Pyroblast |
| radiance | radiance | de radiance | Radiance |
| seeking | chercheur | à tête chercheuse | PolymerPointer |
| shocking | choquant | à électrochoc | EMPRounds |
| shredding | déchiqueteur | à déchiqueter | HollowPointRounds |
| slow | lent | à cadence lente | HeavyReceiver |
| strengthening | fortifiant | de renforcement | StrengtheningMedication |
| terrifying | terrifiant | de terreur | GridTentacle |
| twisted | tordu | à torsades | LongTentacleBlade, UncontrollableTentacleBlade |
| ugly | laid | moche | Ugly |

## `vanillaexpanded.vwec` (27)

| Anglais | Actuel | Proposé | Traits |
|---|---|---|---|
| amplified | amplifié | à amplificateur | OverdrawnCoils |
| azure | azur | d'azur | IonizedSabot |
| bypass | dérivé | à dérivation | BypassRelay |
| capacitor | condensateur | à condensateur | Hypercapacitors |
| charged | chargé | sous tension | IonizedSabot |
| constant | constant | à régime constant | InertialCore |
| devastating | dévastateur | de dévastation | OverdrawnCoils |
| glowing | luisant | à lueur | IonizedSabot |
| heavy-charge | charge lourde | à charge lourde | OverdrawnCoils |
| hyper-burst | hyper-rafale | à hyper-rafales | Hypercapacitors |
| inertial | inertiel | à inertie | InertialCore |
| inverted | inversé | à polarité inversée | InvertedRailTuning |
| ionized | ionisé | à ions | IonizedSabot |
| optimized | optimisé | à rendement optimisé | BypassRelay |
| overdrawn | surtiré | en surtension | OverdrawnCoils |
| penetrating | pénétrant | à forte pénétration | InertialCore |
| piercing | perçant | perce-cuirasse | InertialCore |
| plasma | plasma | à plasma | IonizedSabot |
| quick-charge | charge rapide | à charge rapide | BypassRelay |
| rapid-discharge | décharge rapide | à décharge rapide | Hypercapacitors |
| showering | arroseur | d'arrosage | Hypercapacitors |
| slow-burn | combustion lente | à combustion lente | OverdrawnCoils |
| snap-shot | tir instinctif | à tir instinctif | BypassRelay |
| split-range | portée partagée | à double portée | InvertedRailTuning |
| swift | vif | véloce | BypassRelay |
| tuned | réglé | à réglage fin | InvertedRailTuning |
| twin-linked | couplé | à canons couplés | Hypercapacitors |

## `notdvd.fraymod` (15)

| Anglais | Actuel | Proposé | Traits |
|---|---|---|---|
| amber-lined | doublé d'ambre | à doublure d'ambre | IchorousRounds |
| crystalline | cristallin | de cristal | SpireglassRounds |
| foglinked | lié à la brume | des brumes | IchorousRounds |
| fractalized | fractalisé | à fractales | SpireglassRounds |
| fractured | fracturé | à fractures | SpireglassRounds |
| fraytouched | touché par Fray | de Fray | IchorousRounds |
| ichorous | ichoreux | d'ichor | IchorousRounds |
| impaling | empaleur | à empaler | SpireglassRounds |
| murk-lined | veiné de murk | à veines de murk | SpireglassRounds |
| psyblighting | psyflétrissant | à psyflétrissure | IchorousRounds |
| scored | entaillé | à entailles | IchorousRounds |
| searing | brûlant | à brûlures | IchorousRounds |
| skewering | transperceur | à embrocher | SpireglassRounds |
| spiretouched | touché par la flèche | de la flèche | SpireglassRounds |
| vitreous | vitreux | de verre | SpireglassRounds |

## `shunter.bettertradersguild` (11)

| Anglais | Actuel | Proposé | Traits |
|---|---|---|---|
| argent | argentin | aux reflets d'argent | SilverInlay, SilverInlayMelee |
| fine | raffiné | d'orfèvre | SilverInlay, SilverInlayMelee |
| gilded | orné d'or | à dorures | GoldInlay (patch) |
| gleaming | étincelant | au poli étincelant | SilverInlay, SilverInlayMelee |
| silver | argent | en argent | SilverInlay, SilverInlayMelee |
| silvered | argenté | d'argent | SilverInlay, SilverInlayMelee |

## `shunter.uniquemeleeweapons` (1)

| Anglais | Actuel | Proposé | Traits |
|---|---|---|---|
| violet-sheened | violet émail | aux reflets violets | Enameled |

## `amegakull.scvrole` (1)

| Anglais | Actuel | Proposé | Traits |
|---|---|---|---|
| hand cannoned | surpuissant | façon canon à main | AmeHandCannon |
