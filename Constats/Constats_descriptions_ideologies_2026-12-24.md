# Descriptions d'idéologies : corrections proposées (24/12/2026)

Statut : **validé par l’utilisateur le 24/12/2026**. Corrections dans le mod `FrenchOfficialFixes` ; envoyé le 27/12/2026 ([PR 632](https://github.com/Ludeon/RimWorld-fr/pull/632), et huit lignes dans la 629).

## Principe

Les phrases officielles mettent un article fixe devant des mots dont le jeu ne donne pas le genre : « descendit dans le mosquée », « des fusil d'assauts », « une vie sanglant ». Les noms sont donc portés par un mot au genre connu, ou placés en apposition :

| Symbole | Avant | Après |
|---|---|---|
| `[place_summary]` | sur le [place_summary] [place_name] | sur [place_name], [place_summary], … |
| `[place_powerCenter]` | au [place_powerCenter] | au siège du pouvoir ([place_powerCenter]) |
| `[place_community]` | dans une [place_community] | dans un lieu sûr ([place_community]), chez eux (…) |
| `[place_personalWeapon]` | avec des [place_personalWeapon]s | [place_personalWeapon] à la main |
| `[place_job]` | un [place_job] nommé [founderName] | [founderName], [place_job], … |
| `[altarName]`, `[ritualName]`, `[relic0_name]` | un [altarName], le [ritualName], la [relic0_name] | le monument / le rituel / la relique + nom |
| `[altarRoomLabel]` | dans le [altarRoomLabel] | dans son lieu saint (le mot « temple », « mosquée »… n'est plus cité) |
| `[deity0_type]` | le [deity0_type] [deity0_name] | [deity0_name], [deity0_type], … |
| `[veneratedAnimal]` | un [veneratedAnimal] | un animal de l'espèce [veneratedAnimal] |
| `[memeAdjective]` | une vie [memeAdjective] | un mode de vie [memeAdjective] |

Vérification par tirages simulés (60 000 descriptions, avec le vrai `LanguageWorker_French` et les correctifs du mod) : 2 100 anomalies détectées avec les textes actuels, aucune faute restante avec les nouveaux, hors le point ci-dessous. Le simulateur imite le tirage du jeu, il ne remplace pas un essai en jeu.

Point laissé : Sophiamunda (Royalty) n'a pas de `place_powerCenter`, en anglais non plus ; le jeu ne trouvera donc rien à écrire à cet endroit.

## A. Article ou accord devant un mot de genre inconnu (96)

### AnimistDescription

- `animistProphecy`
  - EN : [itIsSaid] that the spirit of the great [relic0_name] will one day grant its wielder power over all spirits.
  - Avant : [itIsSaid] que l'esprit du grand [relic0_name] accordera un jour à son porteur le pouvoir sur tous les esprits.
  - **Après : [itIsSaid] que l'esprit de la grande relique [relic0_name] accordera un jour à son porteur le pouvoir sur tous les esprits.**

### IdeologicalFounder

- `story`
  - EN : [founderName]'s speech at a [ritualName] inspired many to lead a [memeAdjective] life.
  - Avant : Le discours de [founderName] lors d'un [ritualName] inspira de nombreuses personnes à mener une vie [memeAdjective].
  - **Après : Le discours de [founderName] lors du rituel [ritualName] inspira à de nombreuses personnes un mode de vie [memeAdjective].**

- `story`
  - EN : None could surpass [founderName]'s understanding of [memeConcept], and [founder_pronoun] was appointed the first [leaderTitle] of the [memberNamePlural].
  - Avant : Aucun ne pouvait surpasser la compréhension de [founderName] de [memeConcept], et [founder_pronoun] fut nommé[founder_suffix] premier [leaderTitle] des [memberNamePlural].
  - **Après : Personne ne pouvait surpasser [founderName] dans la compréhension de [memeConcept], et [founder_pronoun] fut la première personne à porter le titre de [leaderTitle] des [memberNamePlural].**

- `story`
  - EN : [founderName] carried a [relic0_thingDef_label] named [relic0_name] with [founder_objective] everywhere to remind people to live a [memeAdjective] life.
  - Avant : [founderName] portait un [relic0_thingDef_label] nommé [relic0_name] avec [founder_objective] partout pour rappeler aux gens de vivre une vie [memeAdjective].
  - **Après : [founderName] emportait partout une relique nommée [relic0_name] ([relic0_thingDef_label]) pour rappeler aux gens de suivre un mode de vie [memeAdjective].**

### IdeologicalLesson

- `attributionSource`
  - EN : [memeAdjective] [memeConcept]
  - Avant : [memeConcept] [memeAdjective]
  - **Après : Traité [memeAdjective] sur [memeConcept]**

- `attributionSource`
  - EN : A [memeAdjective] Life
  - Avant : Une vie [memeAdjective]
  - **Après : Un chemin de vie [memeAdjective]**

- `lessonIntro`
  - EN : Even as a child on the [place_summary] [place_name], I knew that
  - Avant : Même en étant enfant sur le [place_summary] [place_name], je savais que
  - **Après : Même pendant mon enfance sur [place_name], [place_summary], je savais que**

- `lessonIntro`
  - EN : During a school class in the [place_community], a student threw a [thrownObject] and it hit me in the head. It was then I realized that
  - Avant : Lors d'un cours dans la [place_community], un élève a lancé un [thrownObject] et il m'a frappé à la tête. C'est alors que j'ai réalisé que
  - **Après : Un jour, en classe ([place_community]), un élève a lancé un [thrownObject] qui a atterri sur ma tête. C'est alors que j'ai réalisé que**

- `lessonIntro`
  - EN : As each year passed on the [place_summary] [place_name], one thing became increasingly clear: that
  - Avant : Au fur et à mesure que s'écoulait le [place_summary] [place_name], une chose devenait de plus en plus claire : que
  - **Après : À mesure que les années passaient sur [place_name], [place_summary], une chose devenait de plus en plus claire : que**

- `thrownObject`
  - EN : toy [place_personalWeapon]
  - Avant : jouet [place_personalWeapon]
  - **Après : jouet en forme de [place_personalWeapon]**

### TheistFounder

- `intro`
  - EN : The people of the [place_summary] [place_name] lived under the [memeAdjective] supervision of [deity0_name].
  - Avant : Les habitants de [place_summary] [place_name] vivaient sous la [memeAdjective] supervision de [deity0_name].
  - **Après : Les habitants de [place_name], [place_summary], vivaient sous le regard [memeAdjective] de [deity0_name].**

- `intro`
  - EN : The people of the [place_summary] [place_name], both [memberNamePlural] and others, lived in peace for many years under the watchful eye of [deity0_name].
  - Avant : Les habitants de [place_summary] [place_name], à la fois [memberNamePlural] et d'autres, vécurent en paix pendant de nombreuses années sous l'œil vigilant de [deity0_name].
  - **Après : Les habitants de [place_name], [place_summary], [memberNamePlural] ou non, vécurent en paix pendant de nombreuses années sous l'œil vigilant de [deity0_name].**

- `intro`
  - EN : The [deity0_type], [deity0_name], revealed [deity0_objective]self to the people of [place_name] so that they may understand [memeConcept], and guided them.
  - Avant : Le [deity0_type], [deity0_name], se révéla aux habitants de [place_name] afin qu'ils puissent comprendre [memeConcept], et les guida.
  - **Après : [deity0_name], [deity0_type], se révéla aux habitants de [place_name] afin qu'ils puissent comprendre [memeConcept], et les guida.**

- `intro`
  - EN : On the [place_summary] [place_name], during the [ritualName], people would come to the [altarName] at the [altarRoomLabel] of [deity0_name] and pray with [memeConcept] in their hearts.
  - Avant : Sur le [place_summary] [place_name], pendant le [ritualName], les gens vinrent au [altarName] au [altarRoomLabel] de [deity0_name] et prièrent avec [memeConcept] dans leur cœur.
  - **Après : Sur [place_name], [place_summary], pendant le rituel [ritualName], les gens venaient au lieu saint de [deity0_name] se recueillir devant le monument [altarName] et prier, [memeConcept] dans le cœur.**

- `conflict`
  - EN : Then the [foeLeader] came. [foeLeader_possessive] [foeSoldiers] killed many worshippers of [deity0_name] with [place_personalWeapon]s.
  - Avant : Puis le [foeLeader] vint. Ses [foeSoldiers] tuèrent de nombreux adorateurs de [deity0_name] avec des [place_personalWeapon].
  - **Après : Puis le [foeLeader] vint. Ses [foeSoldiers], [place_personalWeapon] à la main, tuèrent de nombreux adorateurs de [deity0_name].**

- `conflict`
  - EN : A group of [foeSoldiers] arose under a terrible [foeLeader]. They trapped the [memberNamePlural] in a single [place_community].
  - Avant : Un groupe de [foeSoldiers] s'éleva sous la direction d'un terrible [foeLeader]. Ils piégèrent les [memberNamePlural] dans un [place_community].
  - **Après : Un groupe de [foeSoldiers] s'éleva sous la direction d'un terrible [foeLeader]. Ils piégèrent les [memberNamePlural] dans un même lieu ([place_community]).**

- `conflict`
  - EN : There was peace, until a [foeLeader] and [foeLeader_possessive] [foeSoldiers] rebelled against [deity0_name]'s dominion. The [memberNamePlural] were forced to flee to a hidden [place_community].
  - Avant : Il y avait la paix, jusqu'à ce qu'un [foeLeader] et ses [foeSoldiers] se rebellèrent contre la domination de [deity0_name]. Les [memberNamePlural] furent forcés de fuir vers une [place_community] cachée.
  - **Après : Il y avait la paix, jusqu'à ce qu'un [foeLeader] et ses [foeSoldiers] se rebellent contre la domination de [deity0_name]. Les [memberNamePlural] furent forcés de fuir vers un refuge secret ([place_community]).**

- `founderJoin`
  - EN : [deity0_name] came to the [place_job] [founderName] [revelationAdverb], and spoke to [founder_objective] about [memeConcept].
  - Avant : [deity0_name] vint au [place_job] [founderName] [revelationAdverb] et lui parla de [memeConcept].
  - **Après : [deity0_name] apparut [revelationAdverb] à [founderName], [place_job], et lui parla de [memeConcept].**

- `founderJoin`
  - EN : One hero named [founderName] killed a hundred of the [foeSoldiers] using a [place_personalWeapon], and [deity0_name] guided [founder_objective] by speaking through the [relic0_name].
  - Avant : Un[founder_suffix] [founder_hero] nommé[founder_suffix] [founderName] tua une centaine de [foeSoldiers] à l'aide d'une [place_personalWeapon], et [deity0_name] [founder_accusative] guida en parlant à travers la [relic0_name].
  - **Après : Un[founder_suffix] [founder_hero] nommé[founder_suffix] [founderName], [place_personalWeapon] à la main, tua une centaine de [foeSoldiers], et [deity0_name] [founder_accusative] guida en parlant à travers la relique [relic0_name].**

- `victory`
  - EN : [founderName] gathered the [memberNamePlural] in a [place_community] and taught them of [deity0_name]'s wisdom.
  - Avant : [founderName] rassembla les [memberNamePlural] dans une [place_community] et leur enseigna la sagesse de [deity0_name].
  - **Après : [founderName] rassembla les [memberNamePlural] dans un lieu sûr ([place_community]) et leur enseigna la sagesse de [deity0_name].**

### TheistMyth

- `creation`
  - EN : The universe was a void. Then, [deity0_name], bored with eternity, fashioned man and woman from [bodilyOrigin].
  - Avant : L'univers était un vide. Ensuite, [deity0_name], ennuyé par l'éternité, façonna l'homme et la femme [bodilyOrigin].
  - **Après : L'univers était un vide. Ensuite, [deity0_name], que l'éternité ennuyait, façonna l'homme et la femme à partir [bodilyOrigin].**

### FemaleSupremacy

- `animistProphecy`
  - EN : [itIsSaid] that a powerful spirit of destruction will end the universe, but that a woman will wield the spirit of the [relic0_name] recreate the universe anew.
  - Avant : [itIsSaid] qu'un puissant esprit de destruction mettra fin à l'univers, mais qu'une femme utilisera l'esprit du [relic0_name] pour recréer l'univers.
  - **Après : [itIsSaid] qu'un puissant esprit de destruction mettra fin à l'univers, mais qu'une femme utilisera l'esprit de la relique [relic0_name] pour recréer l'univers.**

### MaleSupremacy

- `animistProphecy`
  - EN : [itIsSaid] that a powerful spirit of destruction will seek to end the universe, but that a man will wield the spirit of the [relic0_name] and destroy the destroyer.
  - Avant : [itIsSaid] qu'un puissant esprit de destruction cherchera à mettre fin à l'univers, mais qu'un homme utilisera l'esprit du [relic0_name] et détruira le destructeur.
  - **Après : [itIsSaid] qu'un puissant esprit de destruction cherchera à mettre fin à l'univers, mais qu'un homme utilisera l'esprit de la relique [relic0_name] et détruira le destructeur.**

### Guilty

- `episode`
  - EN : The believers went forth and conquered, burned, and raped for a thousand years, and [deity0_name]'s grief at their depravity consumed [deity0_objective].
  - Avant : Les croyants conquirent et vainquirent, brûlèrent et violèrent pendant mille ans ; et le chagrin de [deity0_name] face à leur dépravation le consuma.
  - **Après : Les croyants conquirent et vainquirent, brûlèrent et violèrent pendant mille ans ; et [deity0_name] se consuma de chagrin face à leur dépravation.**

- `intro`
  - EN : The [memberNamePlural] of the [place_summary] [place_name] neglected their duty to [deity0_name], and let the [altarName] in [deity0_possessive] [altarRoomLabel] come to ruin.
  - Avant : Les [memberNamePlural] du [place_summary] [place_name] négligèrent leur devoir envers [deity0_name] et laissèrent le [altarName] de son/sa [altarRoomLabel] s'effondrer.
  - **Après : Les [memberNamePlural] de [place_name], [place_summary], négligèrent leur devoir envers [deity0_name] et laissèrent le monument [altarName] tomber en ruine dans son lieu saint.**

- `founderJoin`
  - EN : A [place_job] named [founderName] enjoyed the favor of the [foeLeader]. During the [ritualName], [founder_pronoun] saw the [foeSoldiers] of the [foeLeader] secretly kill [memberNamePlural] with [place_personalWeapon]s. [founderName] finally understood [memeConcept], and received [deity0_name]'s blessing.
  - Avant : Un [place_job] nommé [founderName] bénéficia de la faveur du [foeLeader]. Pendant le [ritualName], [founder_pronoun] vit les [foeSoldiers] du [foeLeader] tuer secrètement [memberNamePlural] avec des [place_personalWeapon]. [founderName] comprit finalement [memeConcept] et reçut la bénédiction de [deity0_name].
  - **Après : [founderName], [place_job], bénéficia de la faveur du [foeLeader]. Pendant le rituel [ritualName], [founder_pronoun] vit les [foeSoldiers] du [foeLeader], [place_personalWeapon] à la main, tuer secrètement des [memberNamePlural]. [founderName] comprit finalement [memeConcept] et reçut la bénédiction de [deity0_name].**

- `victory`
  - EN : To atone for half their wrongs, [founderName] gathered half of [deity0_name]'s believers to [founder_objective]self in a [place_community], unleashed [place_massWeapon], and died with them. The second half of atonement continues.
  - Avant : Pour expier la moitié de leurs torts, [founderName] rassembla la moitié des croyants de [deity0_name] à [founder_objective] dans une [place_community], déchaîna [place_massWeapon] et mourut avec eux. La seconde moitié de l'expiation continua.
  - **Après : Pour expier la moitié de leurs torts, [founderName] rassembla autour de [founder_objective] la moitié des croyants de [deity0_name] dans un même lieu ([place_community]), déchaîna [place_massWeapon] et mourut avec eux. La seconde moitié de l'expiation continua.**

### Loyalist

- `episode`
  - EN : A war with the unbelievers followed. One of the believers, [believer_nameFull], seeking advantage, invited the heathens inside the land of [deity0_name], and [deity0_name] became furious at [believer_possessive] betrayal, and struck [believer_objective] down ten thousand times.
  - Avant : Une guerre avec les incroyants s'ensuivit. L'un des croyants, [believer_nameFull], cherchant à prendre l'avantage, invita les païens à l'intérieur du pays de [deity0_name], ce qui rendit [deity0_name] furieux. Pour sa trahison, [deity0_name] frappa dix mille fois.
  - **Après : Une guerre avec les incroyants s'ensuivit. L'un des croyants, [believer_nameFull], cherchant à prendre l'avantage, invita les païens à l'intérieur du pays de [deity0_name], dont la fureur éclata : dix mille coups vinrent punir cette trahison.**

- `intro`
  - EN : A [memeAdjective] community on the [place_summary] [place_name] worshipped [deity0_name] in [deity0_possessive] [altarRoomLabel], and they were steadfast in their faith.
  - Avant : Une communauté [memeAdjective] sur le [place_summary] [place_name] adorait [deity0_name] dans son/sa [altarRoomLabel], et étaient inébranlables dans leur foi.
  - **Après : Sur [place_name], [place_summary], un peuple [memeAdjective] adorait [deity0_name] dans son lieu saint, inébranlable dans sa foi.**

- `founderJoin`
  - EN : [founderName], a [memeAdjective] [place_job], was tortured by the [foeSoldiers], but refused to swear loyalty to the [foeLeader].
  - Avant : [founderName], un [place_job] [memeAdjective], fut torturé par les [foeSoldiers], mais refusa de jurer fidélité au [foeLeader].
  - **Après : [founderName], [place_job] [memeAdjective], subit la torture des [foeSoldiers], mais refusa de jurer fidélité au [foeLeader].**

- `victory`
  - EN : With the strength of [deity0_name], [founderName] and the [memberNamePlural] could not be divided. They defeated the [foeSoldiers] with [place_personalWeapon]s and banished the [foeLeader] from [place_name].
  - Avant : Avec la force de [deity0_name], [founderName] et les [memberNamePlural] ne purent être divisés. Ils vainquirent les [foeSoldiers] avec des [place_personalWeapon] et bannirent le [foeLeader] de [place_name].
  - **Après : Avec la force de [deity0_name], [founderName] et les [memberNamePlural] ne purent être divisés. Ils vainquirent les [foeSoldiers], [place_personalWeapon] à la main, et bannirent le [foeLeader] de [place_name].**

### Supremacist

- `creation`
  - EN : The people of the [place_summary] [place_name] squabbled endlessly, and [deity0_name] became tired of discord and anointed the [memberNamePlural] as the rightful rulers of all.
  - Avant : Les habitants du [place_summary] [place_name] se disputaient sans cesse, et [deity0_name] se lassa de la discorde et oignit les [memberNamePlural] comme le souverain légitime de tous.
  - **Après : Les habitants de [place_name], [place_summary], se disputaient sans cesse, et [deity0_name] se lassa de la discorde et oignit les [memberNamePlural] comme les souverains légitimes de tous.**

- `intro`
  - EN : The people of the [place_summary] [place_name] worshipped [deity0_name]. [deity0_pronoun] saw that they were suited for [memeConcept], and ordained that these worshippers would rule above all others.
  - Avant : Les habitants de [place_summary] [place_name] adoraient [deity0_name]. [deity0_pronoun] vu qu'ils étaient adaptés pour [memeConcept], et ordonna que ces adorateurs règnent sur tous les autres.
  - **Après : Les habitants de [place_name], [place_summary], adoraient [deity0_name]. [deity0_pronoun] vit qu'ils étaient adaptés pour [memeConcept], et ordonna que ces adorateurs règnent sur tous les autres.**

- `founderJoin`
  - EN : A warrior named [founderName] used [place_massWeapon] to destroy a [place_community]. [deity0_name] saw [founderName]'s ruthlessness and anointed [founder_objective] the rightful ruler of all humanity.
  - Avant : Un guerrier nommé [founderName] utilisa [place_massWeapon] pour détruire une [place_community]. [deity0_name] vu le caractère impitoyable de [founderName] et l'a reconnu comme le dirigeant légitime de toute l'humanité.
  - **Après : [founderName], combattant[founder_suffix] hors pair, utilisa [place_massWeapon] pour détruire toute une communauté ([place_community]). [deity0_name] vit le caractère impitoyable de [founderName] et fit de [founder_objective] l'autorité légitime de toute l'humanité.**

### Collectivist

- `intro`
  - EN : The people of the [place_summary] [place_name] worked together in harmony, and built a great [altarName] to honor [deity0_name], who taught them the true value of [memeConcept].
  - Avant : Les habitants du [place_summary] [place_name] travaillèrent ensemble en harmonie et construisirent un grand [altarName] pour honorer [deity0_name], qui leur enseigna la vraie valeur de [memeConcept].
  - **Après : Les habitants de [place_name], [place_summary], travaillèrent ensemble en harmonie et construisirent un grand monument, [altarName], pour honorer [deity0_name], qui leur enseigna la vraie valeur de [memeConcept].**

- `conflict`
  - EN : The [foeLeader] could not abide the family of [memberNamePlural], and sent [foeLeader_possessive] [foeSoldiers] to the [place_community] to divide them against each other.
  - Avant : Le [foeLeader] ne put supporter la famille des [memberNamePlural], et envoya ses [foeSoldiers] sur [place_community] pour les diviser.
  - **Après : Le [foeLeader] ne put supporter la famille des [memberNamePlural], et envoya ses [foeSoldiers] chez eux ([place_community]) pour les diviser.**

- `lessonIntro`
  - EN : The [place_job] stopped contributing but kept eating from the common store. I killed him with a [place_personalWeapon]. The people were shocked, but I explained that
  - Avant : Le [place_job] a cessé de contribuer mais a continué à prendre dans le pot commun. Je l'ai tué avec une [place_personalWeapon]. Les gens étaient choqués, mais j'ai expliqué que
  - **Après : Le [place_job] a cessé de contribuer mais a continué à prendre dans le pot commun. Je l'ai tué, [place_personalWeapon] à la main. Les gens étaient choqués, mais j'ai expliqué que**

### Individualist

- `intro`
  - EN : [deity0_name] spoke to [memberNamePlural] [revelationAdverb], guiding each to travel to the [place_summary] [place_name] where their unique gifts would shine.
  - Avant : [deity0_name] parla aux [memberNamePlural] [revelationAdverb], guidant chacun à se rendre au [place_summary] [place_name] où leurs dons uniques pourraient briller.
  - **Après : [deity0_name] parla aux [memberNamePlural] [revelationAdverb], guidant chacun à se rendre sur [place_name], [place_summary], où leurs dons uniques pourraient briller.**

- `conflict`
  - EN : The [foeLeader] forced the [memberNamePlural] to wear uniforms and work in [foeLeader_possessive] [place_community].
  - Avant : Le [foeLeader] força [memberNamePlural] à porter des uniformes et à travailler dans son/sa [place_community].
  - **Après : Le [foeLeader] força les [memberNamePlural] à porter des uniformes et à travailler dans ses installations ([place_community]).**

- `archistFact`
  - EN : Archotechs notice the one who wields their relics, such as the [relic1_name].
  - Avant : Les archotechs remarquent celui qui brandit leurs reliques, comme le [relic1_name].
  - **Après : Les archotechs remarquent celui qui brandit leurs reliques, comme [relic1_name].**

### AnimalPersonhood

- `creation`
  - EN : [deity0_name] created [sacredAnimalList] and the human on the [place_summary] [place_name] and raised them as siblings.
  - Avant : [deity0_name] créa [sacredAnimalList] et l'humain sur [place_summary] [place_name] et les éleva en tant que frères et sœurs.
  - **Après : [deity0_name] créa [sacredAnimalList] et humain sur [place_name], [place_summary], et les éleva en tant que frères et sœurs.**

- `episode`
  - EN : [deity0_name] brought the animals and the humans of the [place_summary] [place_name] together in a great conference.
  - Avant : [deity0_name] réunit les animaux et les humains de [place_summary] [place_name] lors d'une grande conférence.
  - **Après : [deity0_name] réunit les animaux et les humains de [place_name], [place_summary], lors d'une grande conférence.**

- `intro`
  - EN : [deity0_name] blessed the [place_summary] [place_name] with [sacredAnimalListEnd], and taught the people there to honor the animals.
  - Avant : [deity0_name] bénit le [place_summary] [place_name] avec [sacredAnimalListEnd] et apprit aux habitants à honorer les animaux.
  - **Après : [deity0_name] bénit [place_name], [place_summary], en y installant [sacredAnimalListEnd], et apprit aux habitants à honorer les animaux.**

- `conflict`
  - EN : An evil [foeLeader] ordered the wild animals to be hunted, and [foeLeader_possessive] [foeSoldiers] hunted them with cruel [place_personalWeapon]s.
  - Avant : Un diabolique [foeLeader] ordonna de chasser les animaux sauvages, et ses [foeSoldiers] les chassèrent avec des [place_personalWeapon]s.
  - **Après : Un diabolique [foeLeader] ordonna de chasser les animaux sauvages, et ses [foeSoldiers] les traquèrent, [place_personalWeapon] à la main.**

- `founderJoin`
  - EN : [deity0_name] came to a [place_job] named [founderName] [revelationAdverb] about a [veneratedAnimal]. But [founderName] was the [veneratedAnimal], and the [veneratedAnimal] was [founderName], and [founder_pronoun] understood [deity0_name]'s plan.
  - Avant : [deity0_name] vint à un [place_job] nommé [founderName] [revelationAdverb] à propos d'un [veneratedAnimal]. Mais [founderName] était le [veneratedAnimal], et le [veneratedAnimal] était [founderName], et [founder_pronoun] comprit le plan de [deity0_name].
  - **Après : [deity0_name] apparut [revelationAdverb] à [founderName], [place_job], et lui parla d'un animal de l'espèce [veneratedAnimal]. Mais [founderName] était l'animal, et l'animal était [founderName], et [founder_pronoun] comprit le plan de [deity0_name].**

- `founderJoin`
  - EN : A [place_job] named [founderName] freed many animals that were enslaved by cruel masters, and took them to sanctuary in the [altarRoomLabel] of [deity0_name].
  - Avant : Un [place_job] nommé [founderName] libéra de nombreux animaux réduits en esclavage par des maîtres cruels et les emmena au sanctuaire de [altarRoomLabel] de [deity0_name].
  - **Après : [founderName], [place_job], libéra de nombreux animaux réduits en esclavage par des maîtres cruels et les mit à l'abri dans le lieu saint de [deity0_name].**

- `victory`
  - EN : [founderName] called to the [memberNamePlural] and the animals with [deity0_name]'s voice, and in a great stampede of hoof and paw and foot, trampled the [foeLeader] and [foeLeader_possessive] [foeSoldiers].
  - Avant : [founderName] appela les [memberNamePlural] et les animaux avec la voix de [deity0_name], et dans une grande ruée de sabots, de pattes et de pieds, piétina [foeLeader] et ses [foeSoldiers].
  - **Après : [founderName] appela les [memberNamePlural] et les animaux avec la voix de [deity0_name], et dans une grande ruée de sabots, de pattes et de pieds, piétina le [foeLeader] et ses [foeSoldiers].**

- `lessonIntro`
  - EN : In my daily visitations with the [veneratedOrAnyAnimal]s I learned to truly listen to them. Over and over, in their own way, they repeated their message to me:
  - Avant : Lors de mes visites quotidiennes avec les [veneratedOrAnyAnimal], j'ai appris à vraiment les écouter. Maintes et maintes fois, à leur manière, ils m'ont répété leur message :
  - **Après : Lors de mes visites quotidiennes aux animaux de l'espèce [veneratedOrAnyAnimal], j'ai appris à vraiment les écouter. Maintes et maintes fois, à leur manière, ils m'ont répété leur message :**

- `lessonReinforcement`
  - EN : I didn't believe it myself until a [veneratedOrAnyAnimal] whispered it to me.
  - Avant : Je n'y ai pas cru moi-même jusqu'à ce qu'un [veneratedOrAnyAnimal] me le chuchote.
  - **Après : Je n'y ai pas cru moi-même jusqu'à ce qu'un animal de l'espèce [veneratedOrAnyAnimal] me le chuchote.**

- `sacredAnimalList`
  - EN : the [animal0_thingDef_label], the [animal1_thingDef_label], the [animal2_thingDef_label],
  - Avant : le [animal0_thingDef_label], le [animal1_thingDef_label], le [animal2_thingDef_label],
  - **Après : [animal0_thingDef_label], [animal1_thingDef_label], [animal2_thingDef_label]**

- `sacredAnimalList`
  - EN : the [animal0_thingDef_label], the [animal1_thingDef_label],
  - Avant : le [animal0_thingDef_label], le [animal1_thingDef_label],
  - **Après : [animal0_thingDef_label], [animal1_thingDef_label]**

- `sacredAnimalList`
  - EN : the [animal0_thingDef_label]
  - Avant : le [animal0_thingDef_label]
  - **Après : [animal0_thingDef_label]**

- `sacredAnimalList`
  - EN : the cow, the fox, the bear,
  - Avant : la vache, le renard, l'ours,
  - **Après : vache, renard, ours**

- `sacredAnimalListEnd`
  - EN : the [animal0_thingDef_label], the [animal1_thingDef_label], and the [animal2_thingDef_label]
  - Avant : le [animal0_thingDef_label], le [animal1_thingDef_label], et le [animal2_thingDef_label]
  - **Après : [animal0_thingDef_label], [animal1_thingDef_label] et [animal2_thingDef_label]**

- `sacredAnimalListEnd`
  - EN : the [animal0_thingDef_label], and the [animal1_thingDef_label]
  - Avant : le [animal0_thingDef_label], et la [animal1_thingDef_label]
  - **Après : [animal0_thingDef_label] et [animal1_thingDef_label]**

- `sacredAnimalListEnd`
  - EN : the [animal0_thingDef_label]
  - Avant : le [animal0_thingDef_label]
  - **Après : [animal0_thingDef_label]**

- `sacredAnimalListEnd`
  - EN : the cow, the fox, and the bear
  - Avant : la vache, le renard et l'ours
  - **Après : vache, renard et ours**

### Blindsight

- `intro`
  - EN : The [deity0_type] [deity0_name] used a pathogen to strike the settlers of the [place_summary] [place_name] blind, forcing them to understand that sight is a barrier to divine knowledge.
  - Avant : Le [deity0_type] [deity0_name] utilisa un agent pathogène pour frapper les colons du [place_summary] [place_name] aveugles, les forçant à comprendre que la vue est un obstacle à la connaissance divine.
  - **Après : [deity0_name], [deity0_type], utilisa un agent pathogène pour rendre aveugles les colons de [place_name], [place_summary], les forçant à comprendre que la vue est un obstacle à la connaissance divine.**

- `victory`
  - EN : [founderName] went to the [place_powerCenter] and cut the [foeLeader]'s eyes out with a spoon in a surprise suicide attack. Only then could the [foeLeader] see the divinity of [deity0_name].
  - Avant : [founderName] alla au [place_powerCenter] et retira les yeux du [foeLeader] avec une cuillère lors d'un attentat suicide surprise. Ce n'est qu'alors que le [foeLeader] put voir la divinité de [deity0_name].
  - **Après : [founderName] alla au siège du pouvoir ([place_powerCenter]) et retira les yeux du [foeLeader] avec une cuillère lors d'un attentat suicide surprise. Ce n'est qu'alors que le [foeLeader] put voir la divinité de [deity0_name].**

- `archistProphecy`
  - EN : [inTheEnd], a blind person will pick up the [relic0_name], understand its purpose by its shape, and unlock the wisdom of the archotechs for all humanity.
  - Avant : [inTheEnd], une personne aveugle ramassera la [relic0_name], comprendra son objectif par sa forme et débloquera la sagesse des archotechs pour toute l'humanité.
  - **Après : [inTheEnd], une personne aveugle ramassera la relique [relic0_name], comprendra son objectif par sa forme et débloquera la sagesse des archotechs pour toute l'humanité.**

### Cannibal

- `episode`
  - EN : The [deity0_type] [deity0_name] ate the bodies of [deity0_possessive] enemies.
  - Avant : Le [deity0_type] [deity0_name] mangea les corps de ses ennemis.
  - **Après : [deity0_name], [deity0_type], mangea les corps de ses ennemis.**

- `intro`
  - EN : On the [place_summary] [place_name], there was a human named [deity0_name]. After [deity0_possessive] father died, [deity0_name] ate his flesh and became the [deity0_type].
  - Avant : Sur le [place_summary] [place_name], il y eut un humain nommé [deity0_name]. Après la mort de son père, [deity0_name] mangea sa chair et devint le [deity0_type].
  - **Après : Sur [place_name], [place_summary], il y eut un être humain nommé [deity0_name]. Après la mort de son père, [deity0_name] mangea sa chair et devint [deity0_type].**

- `intro`
  - EN : On the [place_summary] [place_name], during the [ritualName], [deity0_name] came down into the [altarRoomLabel] and ate the flesh of humans in front of the [memberNamePlural].
  - Avant : Sur le [place_summary] [place_name], pendant le [ritualName], [deity0_name] descendit dans le [altarRoomLabel] et mangea la chair des humains devant les [memberNamePlural].
  - **Après : Sur [place_name], [place_summary], pendant le rituel [ritualName], [deity0_name] descendit dans son lieu saint et mangea la chair des humains devant les [memberNamePlural].**

- `founderJoin`
  - EN : A [place_job] named [founderName] was attacked by one of the [foeLeader]'s [foeSoldiers]. [founderName] killed [foeLeader_objective] with a [place_personalWeapon], consumed [foeLeader_possessive] flesh, and gained [deity0_name]'s strength.
  - Avant : Un [place_job] nommé [founderName] fut attaqué par l'un des [foeSoldiers] de [foeLeader]. [founderName] tua [foeLeader_objective] avec une [place_personalWeapon], consomma sa chair et gagna la force de [deity0_name].
  - **Après : [founderName], [place_job], subit l'attaque de l'un des [foeSoldiers] du [foeLeader]. [founderName] le tua, [place_personalWeapon] à la main, consomma sa chair et gagna la force de [deity0_name].**

- `victory`
  - EN : [founderName] led a group of [memberNamePlural] into the [place_powerCenter], killed the [foeLeader], and ate [foeLeader_possessive] flesh. [deity0_name] made [founderName] into the new [foeLeader].
  - Avant : [founderName] conduisit un groupe de [memberNamePlural] dans le [place_powerCenter], tua le [foeLeader] et mangea sa chair. [deity0_name] fit de [founderName] le nouveau [foeLeader].
  - **Après : [founderName] conduisit un groupe de [memberNamePlural] au siège du pouvoir ([place_powerCenter]), tua le [foeLeader] et mangea sa chair. [deity0_name] fit de [founderName] le nouveau [foeLeader].**

### Darkness

- `intro`
  - EN : The [deity0_type] [deity0_name] created a decade-long eclipse to force the first settlers of the [place_summary] [place_name] to understand that [deity0_name]'s truth is found in the shadow.
  - Avant : Le [deity0_type] [deity0_name] créa une éclipse d'une décennie pour forcer les premiers colons du [place_summary] [place_name] à comprendre que la vérité de [deity0_name] se trouvait dans l'ombre.
  - **Après : [deity0_name], [deity0_type], créa une éclipse d'une décennie pour forcer les premiers colons de [place_name], [place_summary], à comprendre que la vérité de [deity0_name] se trouvait dans l'ombre.**

- `victory`
  - EN : In a final strike, the [memberNamePlural] cut the power to the [place_powerCenter] and [founderName] snuck past the [foeSoldiers]. Finding the [foeLeader] in darkness, [founderName] used [founder_possessive] [place_personalWeapon] to send [foeLeader_objective] to the endless black.
  - Avant : Lors d'une dernière grève, les [memberNamePlural] coupèrent l'alimentation du [place_powerCenter] et [founderName] se faufila devant les [foeSoldiers]. Trouvant le [foeLeader] dans les ténèbres, [founderName] utilisa sa [place_personalWeapon] pour envoyer [foeLeader_objective] dans un noir sans fin.
  - **Après : Lors d'une dernière grève, les [memberNamePlural] coupèrent l'alimentation du siège du pouvoir ([place_powerCenter]) et [founderName] se faufila devant les [foeSoldiers]. Trouvant le [foeLeader] dans les ténèbres, [founder_pronoun] l'envoya, [place_personalWeapon] à la main, dans un noir sans fin.**

### FleshPurity

- `intro`
  - EN : On the [place_summary] [place_name] there was a [altarName] in [deity0_name]'s [altarRoomLabel], where the [deity0_type] would bless those of pure flesh.
  - Avant : Sur le [place_summary] [place_name] il y eu un [altarName] dans le [altarRoomLabel] de [deity0_name], où le [deity0_type] bénit ceux de chair pure.
  - **Après : Sur [place_name], [place_summary], le monument [altarName] se dressait dans le lieu saint de [deity0_name], où la divinité bénissait ceux de chair pure.**

- `founderJoin`
  - EN : A [place_job] named [founderName] protested the [foeLeader] by kneeling in front of the [place_powerCenter] and ripping all technology from [founder_possessive] body using [founder_possessive] bare hands.
  - Avant : Un [place_job] nommé [founderName] protesta contre le [foeLeader] en s'agenouillant devant le [place_powerCenter] et en arrachant toute la technologie de son corps à l'aide de ses mains nues.
  - **Après : [founderName], [place_job], protesta contre le [foeLeader] en s'agenouillant devant le siège du pouvoir ([place_powerCenter]) et en arrachant toute la technologie de son corps à l'aide de ses mains nues.**

### HighLife

- `episode`
  - EN : The [deity0_type] [deity0_name] concealed [deity0_possessive] truths in the folds of reality, invisible in normal states of mind.
  - Avant : Le [deity0_type] [deity0_name] cachait ses vérités dans les replis de la réalité, invisibles dans les états d'esprit normaux.
  - **Après : [deity0_name], [deity0_type], cachait ses vérités dans les replis de la réalité, invisibles dans les états d'esprit normaux.**

- `intro`
  - EN : The [place_summary] [place_name] was first discovered by [deity0_name]'s grace, when a drunk starship captain almost crashed into it.
  - Avant : Le [place_summary] [place_name] fut découvert pour la première fois par la grâce de [deity0_name], lorsqu'un capitaine de vaisseau ivre faillit s'y écraser.
  - **Après : On doit à la grâce de [deity0_name] la découverte de [place_name], [place_summary], lorsqu'un capitaine de vaisseau ivre faillit s'y écraser.**

- `victory`
  - EN : The [foeLeader]'s [foeSoldiers], armed with [place_personalWeapon]s, raided the [place_community] of the [memberNamePlural]. [founderName] offered them a peace pipe, and the [foeSoldiers] put down their weapons.
  - Avant : Les [foeSoldiers] du [foeLeader], armés de [place_personalWeapon]s, attaquèrent la [place_community] des [memberNamePlural]. [founderName] leur offrit un calumet de la paix, et les [foeSoldiers] déposèrent leurs armes.
  - **Après : Les [foeSoldiers] du [foeLeader], [place_personalWeapon] à la main, attaquèrent les [memberNamePlural] chez eux ([place_community]). [founderName] leur offrit un calumet de la paix, et les [foeSoldiers] déposèrent leurs armes.**

### Nudism

- `episode`
  - EN : The people wore clothes, and looking up at [deity0_name] asked, "Why aren't you clothed? It is disgusting." And the [deity0_type] replied, "Your form and mine were created from the heavens. To cover them is what is truly disgusting."
  - Avant : Les gens qui portaient des vêtements levèrent les yeux vers [deity0_name], ils demandèrent : « Pourquoi n'êtes-vous pas habillé ? C'est dégoûtant. Et le [deity0_type] répondit: "Votre forme et la mienne ont été créées du ciel. Les couvrir est ce qui est vraiment dégoûtant."
  - **Après : Les gens portaient des vêtements et, levant les yeux vers [deity0_name], demandèrent : « Pourquoi êtes-vous sans vêtements ? C'est dégoûtant. » [deity0_name] répondit : « Votre forme et la mienne ont été créées du ciel. Les couvrir est ce qui est vraiment dégoûtant. »**

- `intro`
  - EN : On the [place_summary] [place_name], a tradition began at the [altarRoomLabel] of [deity0_name] where people would pray nude, and this pleased the [deity0_type].
  - Avant : Au [place_summary] [place_name], une tradition commença à la [altarRoomLabel] de [deity0_name] où les gens prièrent nus, et cela plut à [deity0_type].
  - **Après : Sur [place_name], [place_summary], une tradition commença dans le lieu saint de [deity0_name], où les gens priaient nus, et cela plut à la divinité.**

- `founderJoin`
  - EN : [deity0_name]'s truest follower [founderName] stood before the [place_powerCenter], tore off [founder_possessive] clothes, and displayed [founder_objective]self in defiance of their commands.
  - Avant : Le plus fidèle disciple de [deity0_name] [founderName] se tint devant le [place_powerCenter], arracha ses vêtements et afficha son [founder_objective] au mépris de leurs ordres.
  - **Après : [founderName], disciple fidèle entre tous de [deity0_name], se tint devant le siège du pouvoir ([place_powerCenter]), arracha ses vêtements et exhiba son corps au mépris de leurs ordres.**

### PainIsVirtue

- `intro`
  - EN : [place_summary] [place_name] was never an easy place to live. The [deity0_type] [deity0_pronoun] decided to find out who was truly worthy of [deity0_possessive] favor by adding great suffering to their lives.
  - Avant : [place_summary] [place_name] n'a jamais été un endroit facile à vivre. Le [deity0_type] [deity0_pronoun] décida de découvrir qui était vraiment digne de ses faveurs en ajoutant une grande souffrance à leur vie.
  - **Après : [place_name], [place_summary], n'a jamais été un endroit facile à vivre. [deity0_name], [deity0_type], décida de découvrir qui était vraiment digne de ses faveurs en ajoutant une grande souffrance à leur vie.**

- `victory`
  - EN : [founderName] brought a hundred [memberNamePlural] in front of the [place_powerCenter]. There, they rent and tore their own flesh slowly until they died under the smiling gaze of [deity0_name]. Their suffering proved their righteousness, and the [foeLeader] fell as all became [memberNamePlural].
  - Avant : [founderName] apporta une centaine de [memberNamePlural] devant le [place_powerCenter]. Là, ils déchirèrent leur propre chair jusqu'à en mourir sous le regard souriant de [deity0_name]. Leurs souffrances prouvèrent leur rigueur, et le [foeLeader] tomba alors que tous devinrent [memberNamePlural].
  - **Après : [founderName] apporta une centaine de [memberNamePlural] devant le siège du pouvoir ([place_powerCenter]). Là, ils déchirèrent leur propre chair jusqu'à en mourir sous le regard souriant de [deity0_name]. Leurs souffrances prouvèrent leur rigueur, et le [foeLeader] tomba alors que tous devinrent [memberNamePlural].**

### Proselytizer

- `intro`
  - EN : [memberNamePlural] built a great [altarName] on the [place_summary] [place_name], so that many would come to hear [deity0_name]'s divine word.
  - Avant : [memberNamePlural] construisirent un grand [altarName] sur le [place_summary] [place_name], afin que beaucoup viennent entendre la parole divine de [deity0_name].
  - **Après : Les [memberNamePlural] construisirent un grand monument, [altarName], sur [place_name], [place_summary], afin que beaucoup viennent entendre la parole divine de [deity0_name].**

- `conflict`
  - EN : A spiteful [foeLeader], seeking to deny the word of [deity0_name], told [foeLeader_possessive] [foeSoldiers] to cut out the tongues of any who speak of the [deity0_type].
  - Avant : Un [foeLeader] malveillant, cherchant à nier la parole de [deity0_name], dit à ses [foeSoldiers] de couper la langue de tous ceux qui parleraient du [deity0_type].
  - **Après : Un [foeLeader] malveillant, cherchant à nier la parole de [deity0_name], dit à ses [foeSoldiers] de couper la langue de tous ceux qui parleraient de la divinité.**

- `victory`
  - EN : [founderName] admonished the [foeSoldiers] and reminded them of [deity0_name]'s power, and they put down their [place_personalWeapon]s.
  - Avant : [founderName] réprimanda les [foeSoldiers] et leur rappela le pouvoir de [deity0_name], ils déposèrent alors leurs [place_personalWeapon].
  - **Après : [founderName] réprimanda les [foeSoldiers] et leur rappela le pouvoir de [deity0_name], ils déposèrent alors leurs armes.**

- `archistProphecy`
  - EN : [inTheEnd], the archotechs will voice their final wisdom to the holder of the [relic0_name], who must preach this wisdom to those who would listen.
  - Avant : [inTheEnd], les archotechs exprimeront leur sagesse finale au détenteur de la [relic0_name], qui doit prêcher cette sagesse à ceux qui voudraient les écouter.
  - **Après : [inTheEnd], les archotechs exprimeront leur sagesse finale au détenteur de la relique [relic0_name], qui doit prêcher cette sagesse à ceux qui voudraient les écouter.**

### Raider

- `intro`
  - EN : The [place_summary] [place_name] was originally a raider hideout. [deity0_name] ruled there and drove the authorities away.
  - Avant : Le [place_summary] [place_name]  fut à l'origine un repaire de pilleurs. [deity0_name] y régna et chassa les autorités.
  - **Après : [place_name], [place_summary], fut à l'origine un repaire de pilleurs. [deity0_name] y régna et chassa les autorités.**

### Rancher

- `intro`
  - EN : The early [ranchingAnimal] ranchers of the [place_summary] [place_name] built a great [altarName] to [deity0_name].
  - Avant : Les premiers éleveurs [ranchingAnimal] de [place_summary] [place_name] construisirent un grand [altarName] à [deity0_name].
  - **Après : Sur [place_name], [place_summary], les premiers éleveurs d'animaux de l'espèce [ranchingAnimal] construisirent un grand monument à [deity0_name], [altarName].**

- `founderJoin`
  - EN : [memberName]'s savior [founderName] was born on a spring morning in a humble barn, amidst [ranchingAnimal]s, and [founder_possessive] parents were a [rancherParent1] and a [rancherParent2].
  - Avant : Le sauveur de [memberName] [founderName] est né un matin de printemps dans une humble grange, au milieu de [ranchingAnimal]s, et ses parents étaient un [rancherParent1] et une [rancherParent2].
  - **Après : [founderName], à qui les [memberNamePlural] doivent leur salut, naquit un matin de printemps dans une humble grange, au milieu d'animaux de l'espèce [ranchingAnimal], et ses parents étaient un [rancherParent1] et une [rancherParent2].**

- `victory`
  - EN : [founderName] rode to the [place_community] on a fine horse, and challenged the [foeLeader] to a duel with [place_personalWeapon]s at noon. The [foeLeader] could not refuse or else lose the trust of the [foeSoldiers]. [founderName] killed the [foeLeader] dead.
  - Avant : [founderName] se rendit à la [place_community] sur un bon cheval et défia le [foeLeader] en duel avec [place_personalWeapon]s à midi. Le [foeLeader] ne pouvait refuser sans perdre la confiance de ses [foeSoldiers]. [founderName] tua le [foeLeader].
  - **Après : [founderName] arriva au point de rencontre ([place_community]) sur un bon cheval et défia le [foeLeader] en duel à midi, [place_personalWeapon] à la main. Le [foeLeader] ne pouvait refuser sans perdre la confiance de ses [foeSoldiers]. [founderName] tua le [foeLeader].**

### Transhumanist

- `intro`
  - EN : On the [place_summary] [place_name], the [memberNamePlural] found the words of [deity0_name] whispering to them through their machines.
  - Avant : Sur le [place_summary] [place_name], les [memberNamePlural] trouvèrent les mots de [deity0_name] chuchotant à travers leurs machines.
  - **Après : Sur [place_name], [place_summary], les [memberNamePlural] trouvèrent les mots de [deity0_name] chuchotant à travers leurs machines.**

- `conflict`
  - EN : A luddite [foeLeader] envied the enhanced progress of the [memberNamePlural], and [foeLeader_possessive] [foeSoldiers] destroyed their workshops with [place_personalWeapon]s.
  - Avant : Un luddite [foeLeader] envia les progrès accrus des [memberNamePlural]. Ses [foeSoldiers] détruisirent leurs ateliers avec des [place_personalWeapon].
  - **Après : Un [foeLeader] luddite envia les progrès accrus des [memberNamePlural]. Ses [foeSoldiers] détruisirent leurs ateliers, [place_personalWeapon] à la main.**

- `animistProphecy`
  - EN : [itIsSaid] that one day the wielder of the [relic0_name] will summon its spirit who will teach humanity the ultimate bio-fusion technology.
  - Avant : [itIsSaid] qu'un jour, le porteur de [relic0_name] invoquera son esprit qui enseignera à l'humanité la technologie ultime de bio-fusion.
  - **Après : [itIsSaid] qu'un jour, le porteur de la relique [relic0_name] invoquera son esprit qui enseignera à l'humanité la technologie ultime de bio-fusion.**

### TreeConnection

- `intro`
  - EN : When the original arborists first came to the [place_summary] [place_name], they created a sacred grove of [TreeType] where they could worship the [deity0_type] [deity0_name].
  - Avant : Lorsque les premiers arboriculteurs sont arrivés au [place_summary] [place_name], ils créèrent un bosquet sacré de [TreeType] où ils pouvaient adorer le [deity0_type] [deity0_name].
  - **Après : Lorsque les premiers arboriculteurs arrivèrent sur [place_name], [place_summary], ils créèrent un bosquet sacré de [TreeType] où ils pouvaient adorer [deity0_name], [deity0_type].**

- `victory`
  - EN : [founderName] found the [foeLeader] sleeping in the [place_powerCenter], and placed an acorn upon the [foeLeader]'s chest. With [deity0_name]'s fierce power it rooted there, growing through [foeLeader_possessive] body, taking our revenge on the tree-killer.
  - Avant : [founderName] trouva le [foeLeader] endormi dans le [place_powerCenter] et plaça un gland sur la poitrine du [foeLeader]. Avec le pouvoir féroce de [deity0_name], il s'est enraciné là, se développant à travers le corps de [foeLeader], prenant notre revanche sur le tueur d'arbres.
  - **Après : [founderName] trouva le [foeLeader] endormi au siège du pouvoir ([place_powerCenter]) et plaça un gland sur sa poitrine. Avec le pouvoir féroce de [deity0_name], le gland s'enracina là, se développant à travers le corps du [foeLeader], prenant notre revanche sur le tueur d'arbres.**

### Tunneler

- `intro`
  - EN : When the first settlers came to the [place_summary] [place_name], the [deity0_type] [deity0_name] used a brutal solar flare to force them to live underground, so they could hear [deity0_possessive] wisdom in the stillness of the tunnels.
  - Avant : Lorsque les premiers colons arrivèrent au [place_summary] [place_name], le [deity0_type] [deity0_name] utilisa une éruption solaire brutale pour les forcer à vivre sous terre, afin qu'ils puissent entendre sa sagesse dans le silence des tunnels.
  - **Après : Lorsque les premiers colons arrivèrent sur [place_name], [place_summary], [deity0_name], [deity0_type], utilisa une éruption solaire brutale pour les forcer à vivre sous terre, afin qu'ils puissent entendre sa sagesse dans le silence des tunnels.**

- `victory`
  - EN : The [memberNamePlural] dug a tunnel under the [foeLeader]'s [place_powerCenter], and [founderName] used pheromones to summon giant insects which overran the [foeLeader]'s [foeSoldiers]. [founderName] dragged the [foeLeader] down to a deep dungeon and imprisoned [foeLeader_objective].
  - Avant : Les [memberNamePlural] creusèrent un tunnel sous le [place_powerCenter] de [foeLeader], et [founderName] utilisa des phéromones pour invoquer des insectes géants qui ont envahi les [foeSoldiers] de [foeLeader]. [founderName] traîna le [foeLeader] dans un donjon profond et l'emprisonna.
  - **Après : Les [memberNamePlural] creusèrent un tunnel sous le siège du pouvoir ([place_powerCenter]) du [foeLeader], et [founderName] utilisa des phéromones pour invoquer des insectes géants qui envahirent les [foeSoldiers] du [foeLeader]. [founderName] traîna le [foeLeader] dans un donjon profond et l'emprisonna.**

### HumanPrimacy

- `intro`
  - EN : The first crashlanded settlers of the [place_summary] [place_name] were beset by manhunting [Animal]s. [deity0_name] intervened, slaying the beasts and making clear [deity0_possessive] preference for the human race.
  - Avant : Les premiers colons qui s'écrasèrent sur [place_summary] [place_name] furent attaqués par une meute de [Animal_AnyPlural]. [deity0_name] intervint, tuant les bêtes et indiquant clairement sa préférence pour la race humaine.
  - **Après : Les premiers colons qui s'écrasèrent sur [place_name], [place_summary], furent attaqués par une meute de [Animal_AnyPlural]. [deity0_name] intervint, tuant les bêtes et indiquant clairement sa préférence pour la race humaine.**

- `victory`
  - EN : Because of [founderName]'s actions, the [foeLeader]'s [foeSoldiers] saw [deity0_name]'s truth. They celebrated their shared humanity with the [memberNamePlural] and banished the [foeLeader] to live in the wilderness like an animal.
  - Avant : À cause des actions de [founderName], les [foeSoldiers] de [foeLeader] virent la vérité de [deity0_name]. Ils célébrèrent leur humanité partagée avec les [memberNamePlural] et bannirent le [foeLeader] pour vivre dans le désert comme un animal.
  - **Après : À cause des actions de [founderName], les [foeSoldiers] du [foeLeader] virent la vérité de [deity0_name]. Ils célébrèrent leur humanité partagée avec les [memberNamePlural] et bannirent le [foeLeader] pour vivre dans le désert comme un animal.**

### NaturePrimacy

- `intro`
  - EN : The first settlers that arrived at the [place_summary] [place_name] paved over the natural world and killed the animals. [deity0_name] wiped them out to punish them for their disrespect towards [deity0_possessive] creations.
  - Avant : Les premiers colons qui arrivèrent au [place_summary] [place_name] pavèrent l'environnement naturel et tuèrent les animaux. [deity0_name] les anéantit pour les punir de leur manque de respect envers ses créations.
  - **Après : Les premiers colons qui arrivèrent sur [place_name], [place_summary], pavèrent l'environnement naturel et tuèrent les animaux. [deity0_name] les anéantit pour les punir de leur manque de respect envers ses créations.**

- `victory`
  - EN : [founderName] came to the [place_powerCenter], [memberNamePlural] at [founder_possessive] right, and fierce animals at [founder_possessive] left. Together, they fought and won against the [foeLeader] and [foeLeader_possessive] [foeSoldiers].
  - Avant : [founderName] vint au [place_powerCenter], [memberNamePlural] à sa droite et des animaux féroces à sa gauche. Ensemble, ils se battirent et gagnèrent contre [foeLeader] et ses [foeSoldiers].
  - **Après : [founderName] vint au siège du pouvoir ([place_powerCenter]), les [memberNamePlural] à sa droite et des animaux féroces à sa gauche. Ensemble, ils se battirent et gagnèrent contre le [foeLeader] et ses [foeSoldiers].**

## B. Accord avec le fondateur ou la fondatrice, dont le genre est connu (22)

### TheistFounder

- `founderJoin`
  - EN : A renowned [place_job] named [founderName] brought the [memberNamePlural] together, and even recruited some of the [foeSoldiers].
  - Avant : Un[founder_suffix] renommé[founder_suffix] [place_job] nommé[founder_suffix] [founderName] réunit les [memberNamePlural] et recruta certains des [foeSoldiers].
  - **Après : [founderName], [place_job] de renom, réunit les [memberNamePlural] et recruta certains des [foeSoldiers].**

- `founderJoin`
  - EN : A [place_job] named [founderName] stood up and spoke out against the [foeLeader], and [deity0_name] blessed [founderName].
  - Avant :  Un[founder_suffix] [place_job] nommé[founder_suffix] [founderName] se leva et se prononça contre le [foeLeader], et [deity0_name] bénit [founderName].
  - **Après : [founderName], [place_job], se leva et se prononça contre le [foeLeader], et [deity0_name] bénit [founderName].**

### Loyalist

- `setup`
  - EN : At the beginning, [founderName]'s movement was battered by governments and religions. [founder_pronoun] never allowed anger to drive [founder_objective] to commit the atrocities that others did, but [founder_pronoun] also never backed down from a fight.
  - Avant : Au début, le mouvement de [founderName] fut réprimé par les gouvernements et les religions. [founder_pronoun] ne laissa jamais la colère la pousser à commettre les atrocités que d'autres ont commises, mais [founder_pronoun] ne recula jamais devant un combat.
  - **Après : Au début, le mouvement de [founderName] fut réprimé par les gouvernements et les religions. [founder_pronoun] ne laissa jamais la colère lui faire commettre les atrocités que d'autres ont commises, mais [founder_pronoun] ne recula jamais devant un combat.**

### Supremacist

- `victory`
  - EN : [founderName] destroyed the capital of [place_name] with [place_massWeapon], killing the [foeLeader]. [founder_pronoun] took [founder_possessive] place as ruler of [place_name] - and the universe beyond.
  - Avant : [founderName] détruisit la capitale de [place_name] avec [place_massWeapon], tuant le [foeLeader]. [founder_pronoun] prit sa place en tant que souverain de [place_name] - et de l'univers.
  - **Après : [founderName] détruisit la capitale de [place_name] avec [place_massWeapon], tuant le [foeLeader]. [founder_pronoun] prit sa place à la tête de [place_name] - et de l'univers.**

### Collectivist

- `founderJoin`
  - EN : A [place_job] named [founderName] threw [founder_objective]self into a fire to protest the [foeLeader], but the [memberNamePlural] pulled [founder_objective] out and made [founder_objective] their leader because of [founder_possessive] devotion to the group.
  - Avant : Un [place_job] nommé [founderName] s'immola par le feu pour protester contre [foeLeader], mais les [memberNamePlural] le sauvèrent et firent de [founder_objective] leur chef en raison de sa dévotion au groupe.
  - **Après : [founderName], [place_job], s'immola par le feu pour protester contre le [foeLeader], mais les [memberNamePlural] [founder_accusative] sauvèrent et firent de [founder_objective] leur chef en raison de sa dévotion au groupe.**

### Individualist

- `founderJoin`
  - EN : A [place_job] named [founderName] was blessed by [deity0_name] and gained miraculous knowledge of the unique power of each and every [memberName]. [founder_pronoun] said to each one what they needed to become their best self.
  - Avant : Un [place_job] nommé [founderName] fut béni par [deity0_name] et acquis une connaissance miraculeuse du pouvoir unique de chaque [memberName]. [founder_pronoun] dit à chacun ce qu'il avait besoin d'entendre pour devenir la meilleure version de lui-même.
  - **Après : [deity0_name] bénit [founderName], [place_job], qui acquit une connaissance miraculeuse du pouvoir unique de chaque [memberName]. [founder_pronoun] dit à chacun ce qu'il avait besoin d'entendre pour devenir la meilleure version de lui-même.**

- `setup`
  - EN : Oppressed by distant rulers who demanded uniform obedience from the people, [founderName] created a rebel movement that smashed the state and built a new land of liberty in its place.
  - Avant : Opprimé par des dirigeants lointains qui exigeaient une obéissance uniforme du peuple, [founderName] créa un mouvement rebelle qui brisa l'État et construisit une nouvelle terre de liberté à sa place.
  - **Après : Opprimé[founder_suffix] par des dirigeants lointains qui exigeaient une obéissance uniforme du peuple, [founderName] créa un mouvement rebelle qui brisa l'État et construisit une nouvelle terre de liberté à sa place.**

### Blindsight

- `founderJoin`
  - EN : A [place_job] named [founderName] lost [founder_possessive] sight when [founder_pronoun] saved a [memberName] from one of [foeLeader]'s [foeSoldiers]. It was only then that [founderName] could truly see the tyranny of the [foeLeader].
  - Avant : Un [place_job] nommé [founderName] perdit la vue lorsqu'[founder_pronoun] sauva un [memberName] de l'un des [foeSoldiers] de [foeLeader]. Ce n'est qu'alors que [founderName] put vraiment voir la tyrannie du [foeLeader].
  - **Après : [founderName], [place_job], perdit la vue lorsqu'[founder_pronoun] sauva un [memberName] de l'un des [foeSoldiers] du [foeLeader]. Ce n'est qu'alors que [founderName] put vraiment voir la tyrannie du [foeLeader].**

### Darkness

- `founderJoin`
  - EN : The prophet [founderName] was born in darkness on [place_name] and lived in darkness [founder_possessive] whole life, so [founder_possessive] voice spoke with the wisdom of [deity0_name].
  - Avant : Le prophète [founderName] naquit dans les ténèbres sur [place_name] et vécut dans les ténèbres toute sa vie, alors sa voix parla avec la sagesse de [deity0_name].
  - **Après : [founderName], prophète, naquit dans les ténèbres sur [place_name] et vécut dans les ténèbres toute sa vie, alors sa voix parla avec la sagesse de [deity0_name].**

### HighLife

- `setup`
  - EN : Cast out from society, our founder [founderName] traveled into the jungle and ingested the exotic herbs there. [founder_pronoun] found truth inside [founder_possessive] own altered consciousness.
  - Avant : Chassé de la société, notre fondateur [founderName] voyagea dans la jungle et y ingéra des herbes exotiques. [founder_pronoun] trouva la vérité dans sa propre conscience altérée.
  - **Après : Chassé[founder_suffix] de la société, [founderName] voyagea dans la jungle et y ingéra des herbes exotiques. [founder_pronoun] trouva la vérité dans sa propre conscience altérée et fonda notre mouvement.**

### Nudism

- `setup`
  - EN : [founderName] was enslaved by the system, uniformed and controlled like the others. One day, [founder_pronoun] tore off all clothing and ran nude, and our movement was born.
  - Avant : [founderName] était asservi par le système, en uniforme et contrôlé comme les autres. Un jour, [founder_pronoun] arracha tous ses vêtements et courut nu, et notre mouvement naquit.
  - **Après : [founderName] était asservi[founder_suffix] par le système, en uniforme et contrôlé[founder_suffix] comme les autres. Un jour, [founder_pronoun] arracha tous ses vêtements et courut nu[founder_suffix], et notre mouvement naquit.**

### PainIsVirtue

- `founderJoin`
  - EN : One special [place_job] named [founderName] developed a painful cancer. Through [founder_possessive] suffering, [founder_pronoun] connected directly with [deity0_name], and learned to inspire other [memberNamePlural].
  - Avant : Un [place_job] spécial nommé [founderName] développa un cancer douloureux. À travers sa souffrance, [founder_pronoun] se connecta directement avec [deity0_name] et apprit à inspirer d'autres [memberNamePlural].
  - **Après : [founderName], [place_job], développa un cancer douloureux. À travers sa souffrance, [founder_pronoun] se connecta directement avec [deity0_name] et apprit à inspirer d'autres [memberNamePlural].**

- `setup`
  - EN : Our movement's founder, [founderName], gained [founder_possessive] first followers by using a whip on [founder_objective]self for days to demonstrate [founder_possessive] devotion.
  - Avant : Le fondateur de notre mouvement, [founderName], gagna ses premiers adeptes en utilisant un fouet sur [founder_objective]-même pendant des jours pour démontrer sa dévotion.
  - **Après : [founderName], à l'origine de notre mouvement, gagna ses premiers adeptes en utilisant un fouet sur [founder_objective]-même pendant des jours pour démontrer sa dévotion.**

### Proselytizer

- `setup`
  - EN : Our founder [founderName] was a great orator, converting thousands as [founder_pronoun] traveled between the cities.
  - Avant : Notre fondateur [founderName] fut un grand orateur, convertissant des milliers de personnes alors qu'[founder_pronoun] voyageait entre les villes.
  - **Après : [founderName], à l'origine de notre mouvement, brillait par son éloquence, convertissant des milliers de personnes alors qu'[founder_pronoun] voyageait entre les villes.**

### Raider

- `founderJoin`
  - EN : A great raider named [founderName] arose, and [founder_possessive] raider band relentlessly pillaged and stole from the camps of the [foeSoldiers].
  - Avant : Un grand pilleur nommé [founderName] apparut, et sa bande de pilleurs pilla et vola sans relâche les camps des [foeSoldiers].
  - **Après : Une grande figure du pillage, [founderName], apparut, et sa bande de pilleurs pilla et vola sans relâche les camps des [foeSoldiers].**

- `setup`
  - EN : Persecuted and imprisoned, [founderName] boiled with rage. [founder_pronoun] escaped, formed [founder_possessive] gang, and returned to ruin the weak who had taken so much from [founder_objective].
  - Avant : Persécuté et emprisonné, [founderName] bouillonna de rage. [founder_pronoun] s'échappa, forma son gang, puis revint pour ruiner les faibles qui lui avaient tant pris.
  - **Après : Persécuté[founder_suffix] et emprisonné[founder_suffix], [founderName] bouillonna de rage. [founder_pronoun] s'échappa, forma son gang, puis revint pour ruiner les faibles qui lui avaient tant pris.**

- `story`
  - EN : One day while walking the streets, [founderName] was surrounded by filthy beggars. [founder_pronoun] beat them down, taking the money from the weak and worthless that it might be put to good use.
  - Avant : Un jour, alors qu'il marchait dans les rues, [founderName] fut entouré de mendiants crasseux. [founder_pronoun] les abattit, prenant l'argent des faibles et des sans valeur afin qu'il puisse être utilisé à bon escient.
  - **Après : Un jour, alors qu'[founder_pronoun] marchait dans les rues, [founderName] fut entouré[founder_suffix] de mendiants crasseux. [founder_pronoun] les abattit, prenant l'argent des faibles et des sans valeur afin qu'il puisse être utilisé à bon escient.**

### Transhumanist

- `founderJoin`
  - EN : A cunning [place_job] named [founderName] fashioned a sensor implant to warn the [memberNamePlural] of the approach of the [foeSoldiers].
  - Avant : Un [place_job] rusé nommé [founderName] fabriqua un implant de capteur pour avertir les [memberNamePlural] de l'approche des [foeSoldiers].
  - **Après : [founderName], [place_job] plein de ruse, fabriqua un implant de capteur pour avertir les [memberNamePlural] de l'approche des [foeSoldiers].**

### TreeConnection

- `founderJoin`
  - EN : The prophet [founderName] was miraculously born from a tree in [place_name], and discovered by [founder_possessive] parents in the boughs of an old [TreeType] tree.
  - Avant : Le prophète [founderName] est miraculeusement né d'un arbre à [place_name], et a été découvert par les parents de [founderName] dans les branches d'un vieil arbre [TreeType].
  - **Après : [founderName], prophète, naquit miraculeusement d'un arbre à [place_name], et ses parents [founder_accusative] découvrirent dans les branches d'un [TreeType] ancien.**

### Tunneler

- `founderJoin`
  - EN : The prophet [founderName] was miraculously born from the stone of [place_name], and discovered when [founder_possessive] parents broke open a fungus-covered geode.
  - Avant : Le prophète [founderName] naquit miraculeusement de la pierre de [place_name] et fut découvert lorsque ses parents ouvrirent une géode recouverte de champignons.
  - **Après : [founderName], prophète, naquit miraculeusement de la pierre de [place_name], et ses parents [founder_accusative] découvrirent en ouvrant une géode recouverte de champignons.**

### HumanPrimacy

- `founderJoin`
  - EN : A [place_job] named [founderName] founded the now-famous xeno-zoo on [place_name]. [founder_pronoun] used animal slaughter performances to teach visitors about [deity0_name]'s desire for humanity to rule nature.
  - Avant : Un [place_job] nommé [founderName] fonda le désormais célèbre xéno-zoo sur [place_name]. [founder_pronoun] utilisa des spectacles d'abattage d'animaux pour expliquer aux visiteurs le désir de [deity0_name] que l'humanité règne sur la nature.
  - **Après : [founderName], [place_job], fonda le désormais célèbre xéno-zoo sur [place_name]. [founder_pronoun] utilisa des spectacles d'abattage d'animaux pour expliquer aux visiteurs le désir de [deity0_name] que l'humanité règne sur la nature.**

### NaturePrimacy

- `founderJoin`
  - EN : As an infant, [founderName] was abandoned in the wilderness. [deity0_name] sent [Animal]s to raise the [founder_objective], and they did. After growing up, [founderName] worked to spread knowledge of the need to unify with nature.
  - Avant : Enfant, [founderName] fut abandonné dans le désert. [deity0_name] envoya des [Animal] pour l'élever. Après avoir grandi, [founderName] travailla à diffuser la connaissance de la nécessité de s'unir à la nature.
  - **Après : Enfant, [founderName] fut abandonné[founder_suffix] dans le désert. [deity0_name] envoya des [Animal_AnyPlural] pour l'élever. Après avoir grandi, [founderName] travailla à diffuser la connaissance de la nécessité de s'unir à la nature.**

## D. Fautes sûres relevées dans les mêmes textes (45)

### ArchistDescription

- `archistProphecy`
  - EN : [inTheEnd], the archotechs will depart. They will bring a select few humans with them, and leave the rest behind to suffer.
  - Avant : [inTheEnd], les archotech partiront. Ils amèneront avec eux quelques humains choisis et laisseront les autres souffrir.
  - **Après : [inTheEnd], les archotechs partiront. Ils amèneront avec eux quelques humains choisis et laisseront les autres souffrir.**

### IdeologicalLesson

- `lessonAttribution`
  - EN : [founder_nameFull], from the keynote to [memeConference_titleCase]
  - Avant : [founder_nameFull], du discours d'ouverture à [memeConference_titleCase]
  - **Après : [founder_nameFull], discours d'ouverture, [memeConference_titleCase]**

- `lessonIntro`
  - EN : I say this not so that you might live the life I lived, but so you might learn the things I learned. That
  - Avant : Je dis cela non pas pour que vous puissiez vivre la vie que j'ai vécue, mais pour que vous puissiez apprendre les choses que j'ai apprises. C'est
  - **Après : Je dis cela non pas pour que vous puissiez vivre la vie que j'ai vécue, mais pour que vous puissiez apprendre les choses que j'ai apprises, à savoir que**

- `lessonIntro`
  - EN : Once the doctor had finished [doctor_possessive] grisly work, I finally knew that
  - Avant : Une fois que le médecin a terminé son travail macabre, j'ai finalement su
  - **Après : Une fois que le médecin a terminé son travail macabre, j'ai finalement su que**

- `lessonIntro`
  - EN : They all seemed so lost. I told them that
  - Avant : Ils semblaient tous tellement perdus. je leur ai dit que
  - **Après : Ils semblaient tous tellement perdus. Je leur ai dit que**

- `lessonIntro`
  - EN : They cried for guidance. I showed them that
  - Avant : Ils ont pleuré pour être guidés. je leur ai montré que
  - **Après : Ils ont pleuré pour être guidés. Je leur ai montré que**

### TheistFounder

- `founderJoin`
  - EN : [founderName] encountered [revelationObject], which spoke in [deity0_name]'s voice about [memeConcept].
  - Avant : [founderName] rencontra [revelationObject], qui parla dans la voix de [deity0_name] à propos de [memeConcept].
  - **Après : [founderName] rencontra [revelationObject], qui parla avec la voix de [deity0_name] à propos de [memeConcept].**

### TheistMyth

- `creation`
  - EN : For an eternity, there was a world of [Color] [materialOrigin], until [deity0_name] created the planets and stars.
  - Avant : Pendant une éternité, il y avait un monde [materialOrigin] [Color], jusqu'à ce que [deity0_name] créa les planètes et les étoiles.
  - **Après : Pendant une éternité, il y avait un monde [materialOrigin] [Color], jusqu'à ce que [deity0_name] crée les planètes et les étoiles.**

- `creation`
  - EN : In an old universe of strife, [deity0_name] whipped up great fire that swept away the last age, and brought forth a new one.
  - Avant : Dans un vieil univers de conflits, [deity0_name] attisa un grand feu qui balaya le dernier âge et en a fait naître un nouveau.
  - **Après : Dans un vieil univers de conflits, [deity0_name] attisa un grand feu qui balaya le dernier âge et en fit naître un nouveau.**

- `episode`
  - EN : Looking upon mankind, [deity0_name] found them as children, and declared [deity0_possessive] dominion over them.
  - Avant : En regardant l'humanité, [deity0_name] les trouva enfantins et déclara sa domination sur eux.
  - **Après : En regardant l'humanité, [deity0_name] la trouva enfantine et déclara sa domination sur elle.**

- `bodilyOrigin`
  - EN : sweat
  - Avant : de l'eau
  - **Après : de la sueur**

### FemaleSupremacy

- `lessonIntro`
  - EN : Once again, a man was explaining to how to do the very thing I had just done. It just reinforced to me that
  - Avant : Une fois encore, un homme m'expliquait comment faire exactement ce que je venais de faire. Cela m'a juste renforcé que
  - **Après : Une fois encore, un homme m'expliquait comment faire exactement ce que je venais de faire. Cela n'a fait que me confirmer que**

### Guilty

- `lessonReinforcement`
  - EN : Perhaps if you atone for our crimes you can truly understand this fact.
  - Avant : Peut-être que si vous expier nos crimes, vous pouvez vraiment comprendre ce fait.
  - **Après : Peut-être que si vous expiez nos crimes, vous pouvez vraiment comprendre ce fait.**

### Loyalist

- `archistProphecy`
  - EN : [inTheEnd], the archotechs will judge the loyalty of humanity. Those that did not simper or boast will be lifted to a transcendence.
  - Avant : [inTheEnd], les archotech jugeront la loyauté de l'humanité. Ceux qui n'ont pas minaudé ou se sont vantés seront élevés à une transcendance.
  - **Après : [inTheEnd], les archotechs jugeront la loyauté de l'humanité. Ceux qui n'ont pas minaudé ou se sont vantés seront élevés à une transcendance.**

### Collectivist

- `lessonReinforcement`
  - EN : If I die teaching the universe this, it will be my greatest triumph.
  - Avant : si je mourrais en enseignant cela à l'univers, cela serait mon plus grand triomphe.
  - **Après : Si je mourais en enseignant cela à l'univers, ce serait mon plus grand triomphe.**

### Individualist

- `story`
  - EN : [founderName] broke every social rule the oppressors tried to enforce, just to show that [founder_pronoun] could.
  - Avant : [founderName] enfreint toutes les règles sociales que les oppresseurs essayaient d'appliquer, juste pour montrer qu'[founder_pronoun] le pouvait.
  - **Après : [founderName] enfreignit toutes les règles sociales que les oppresseurs essayaient d'appliquer, juste pour montrer qu'[founder_pronoun] le pouvait.**

- `archistFact`
  - EN : At death, the archotechs examine the unique morality of each person.
  - Avant : À la mort, les archotech examinent la moralité unique de chaque personne.
  - **Après : À la mort, les archotechs examinent la moralité unique de chaque personne.**

### AnimalPersonhood

- `archistProphecy`
  - EN : [inTheEnd], archotechs will raise humans as equals only if humans treat animals as equals.
  - Avant : [inTheEnd], les archotech n'élèveront les humains sur un pied d'égalité que si les humains traitent les animaux sur un pied d'égalité.
  - **Après : [inTheEnd], les archotechs n'élèveront les humains sur un pied d'égalité que si les humains traitent les animaux sur un pied d'égalité.**

### Blindsight

- `episode`
  - EN : A blind beggar asked [deity0_objective], "Why have you forsaken me? I cannot even see what you have created." [deity0_name] replied, "You see more, not less, for my truth lies in the mind."
  - Avant : Un mendiant aveugle demanda à [deity0_objective], "Pourquoi m'as-tu abandonné ? Je ne peux même pas voir ce que tu as créé." [deity0_name] répondit: "Vous voyez mieux, pas moins, car ma vérité réside dans l'esprit."
  - **Après : Un mendiant aveugle demanda à [deity0_name] : "Pourquoi m'as-tu abandonné ? Je ne peux même pas voir ce que tu as créé." [deity0_name] répondit : "Tu vois mieux, pas moins, car ma vérité réside dans l'esprit."**

- `story`
  - EN : [founderName] visited a blind healer, and instead of teaching the man, found [founder_objective]self being taught, and came to understand that physical sight obscures true vision.
  - Avant : [founderName] rendit visite à un guérisseur aveugle et, au lieu d'enseigner à l'homme, il découvrit que son [founder_objective] s'était instruit et en est venu à comprendre que la vue physique obscurcissait la vraie vision.
  - **Après : [founderName] rendit visite à un guérisseur aveugle et, au lieu d'enseigner à l'homme, reçut son enseignement et en vint à comprendre que la vue physique obscurcissait la vraie vision.**

- `story`
  - EN : [founderName] was blind and took wisdom from sightlessness. [founder_pronoun] once personally removed the eyes of an entire family so that they may see as [founder_pronoun] does.
  - Avant : [fondateurName] était aveugle et apprit la sagesse de l'aveuglement. [founder_pronoun] enleva personnellement les yeux de toute une famille afin qu'ils puissent voir comme [founder_pronoun] voyait.
  - **Après : [founderName] était aveugle et apprit la sagesse de l'aveuglement. [founder_pronoun] enleva personnellement les yeux de toute une famille afin que tous puissent voir comme [founder_pronoun] voyait.**

### Darkness

- `story`
  - EN : [founderName] created a studio where the artists worked in the dark, and it produced many masterpieces.
  - Avant : [founderName] créa un studio où les artistes travaillaient dans le noir, et il produit de nombreux chefs-d'œuvre.
  - **Après : [founderName] créa un studio où les artistes travaillaient dans le noir, et qui produisit de nombreux chefs-d'œuvre.**

### FleshPurity

- `episode`
  - EN : The unclean, tattooed, pierced, and modified were cast into the ocean by [deity0_name].
  - Avant : Les impuretés, tatouées, percées et modifiées furent jetées dans l'océan par [deity0_name].
  - **Après : Les impurs, tatoués, percés et modifiés, furent jetés dans l'océan par [deity0_name].**

- `archistBasis`
  - EN : From their beginning, archotechs drew a clear line between beings of flesh and beings of technology, and that line should not be blurred.
  - Avant : Dès leurs débuts, les archotech ont tracé une ligne claire entre les êtres de chair et les êtres de technologie, et cette ligne ne doit pas être floue.
  - **Après : Dès leurs débuts, les archotechs ont tracé une ligne claire entre les êtres de chair et les êtres de technologie, et cette ligne ne doit pas être floue.**

### HighLife

- `founderJoin`
  - EN : When all seemed lost, [deity0_name] came to the prophet [founderName] in a drug-fueled haze and gave [founder_objective] the unique perspective needed to defeat the [foeSoldiers].
  - Avant : Quand tout sembla perdu, [deity0_name] vint voir le prophète [founderName] dans une brume alimentée par la drogue et donna à [founder_objective] la perspective unique nécessaire pour vaincre les [foeSoldiers].
  - **Après : Quand tout sembla perdu, [deity0_name] apparut à [founderName], prophète, dans une brume alimentée par la drogue et lui donna la perspective unique nécessaire pour vaincre les [foeSoldiers].**

- `lessonIntro`
  - EN : Getting high once wasn't enough, man. We had to do it a thousand times, then all the puzzle pieces fit together in my blown-open brain like a house falling down, but like, backwards. I saw that
  - Avant : Se défoncer une fois n'était pas suffisant, mec. Nous avons dû le faire des milliers de fois, puis toutes les pièces du puzzle s'emboîtèrent dans mon cerveau éventré comme une maison qui s'effondre, mais comme à l'envers. J'ai compris
  - **Après : Se défoncer une fois n'était pas suffisant, mec. Nous avons dû le faire des milliers de fois, puis toutes les pièces du puzzle s'emboîtèrent dans mon cerveau éventré comme une maison qui s'effondre, mais comme à l'envers. J'ai compris que**

- `lesson`
  - EN : a friend isn't a friend unless you've drifted through the mind-verse together
  - Avant : qu'un ami n'était pas un ami à moins que vous ayez dérivé ensemble à travers le verset mental
  - **Après : un ami n'était pas un ami à moins que vous ayez dérivé ensemble à travers le verset mental**

- `memeConcept`
  - EN : drugs
  - Avant : la drogues
  - **Après : la drogue**

### Nudism

- `memeAdjective`
  - EN : nude
  - Avant : nudité
  - **Après : dénudé**

### PainIsVirtue

- `memeAdjective`
  - EN : pain
  - Avant : douleur
  - **Après : douloureux**

### Proselytizer

- `founderJoin`
  - EN : [deity0_name] blessed a [place_job] named [founderName] with great charisma, and none could turn away when [founder_pronoun] spoke.
  - Avant : [deity0_name] bénit un [place_job] nommé [founderName] avec un grand charisme, et personne ne pu se détourner lorsque [founder_pronoun] parla.
  - **Après : [deity0_name] bénit [founderName], [place_job], avec un grand charisme, et personne ne put se détourner lorsque [founder_pronoun] parla.**

### Raider

- `lessonIntro`
  - EN : The prey people can teach you things even as they die under your knife. One old lady taught me that
  - Avant : Les proies peuvent vous apprendre des choses même s'ils meurent sous votre couteau. Une vieille dame m'a appris que
  - **Après : Les proies peuvent vous apprendre des choses même si elles meurent sous votre couteau. Une vieille dame m'a appris que**

- `archistProphecy`
  - EN : [inTheEnd], humanity will use an archotech relic, [relic0_name], to uncover a weakness of the archotechs and plunder their wisdom and wealth.
  - Avant : [inTheEnd], l'humanité utilisera une relique archotech, [relic0_name], pour découvrir une faiblesse des archotech et piller leur sagesse et leur richesse.
  - **Après : [inTheEnd], l'humanité utilisera une relique archotech, [relic0_name], pour découvrir une faiblesse des archotechs et piller leur sagesse et leur richesse.**

### Rancher

- `conflict`
  - EN : A powerful [foeLeader] despised the [memberNamePlural] and their ways, and bought up all the grasslands to grow [Vegetable]s.
  - Avant : Un puissant [foeLeader] méprisa les [memberNamePlural] et leurs manières, et acheta toutes les prairies pour y faire pousser des [Légumes].
  - **Après : Un puissant [foeLeader] méprisa les [memberNamePlural] et leurs manières, et acheta toutes les prairies pour y faire pousser des [Vegetable_AnyPlural].**

- `memeAdjective`
  - EN : ranch
  - Avant : ranch
  - **Après : pastoral**

### Transhumanist

- `memeConcept`
  - EN : silicon
  - Avant : silicon
  - **Après : silicium**

### TreeConnection

- `episode`
  - EN : [deity0_name]'s forests renew the air that [deity0_possessive] people breathe, and give the boughs under which they shelter, and is the larder in which they forage.
  - Avant : Les forêts de [deity0_name] renouvellent l'air que son peuple respire, donnent les branches sous lesquelles ils s'abritent, et est le garde-manger dans lequel ils se nourrissent.
  - **Après : Les forêts de [deity0_name] renouvellent l'air que son peuple respire, donnent les branches sous lesquelles il s'abrite, et sont le garde-manger dans lequel il se nourrit.**

- `memeAdjective`
  - EN : barky
  - Avant : barky
  - **Après : noueux**

### Tunneler

- `conflict`
  - EN : A claustrophobic [foeLeader] proposed using [dangerousMining] to mine for minerals, putting the [memberNamePlural]' underground homes at risk.
  - Avant : Un [foeLeader] claustrophobe proposa d'utiliser [dangerousMining] pour extraire des minéraux, mettant en danger les maisons souterraines des [memberNamePlural]
  - **Après : Un [foeLeader] claustrophobe proposa d'utiliser [dangerousMining] pour extraire des minéraux, mettant en danger les maisons souterraines des [memberNamePlural].**

- `story`
  - EN : [founderName] hid treasures in deep caverns, so that [memberNamePlural] would learn to dig deep for them.
  - Avant : [founderName] cacha des trésors dans des cavernes souterraine, afin que les [memberNamePlural] puissent apprendre à creuser profondément.
  - **Après : [founderName] cacha des trésors dans des cavernes souterraines, afin que les [memberNamePlural] puissent apprendre à creuser profondément.**

- `animistFact`
  - EN : The most noble spirits are those of the stone, and the deeper stones are stronger and more good than those above.
  - Avant : Les esprits les plus nobles sont ceux de la pierre, et les pierres plus profondes sont plus fortes et meilleur que celles d'en haut.
  - **Après : Les esprits les plus nobles sont ceux de la pierre, et les pierres plus profondes sont plus fortes et meilleures que celles d'en haut.**

### HumanPrimacy

- `creation`
  - EN : [deity0_name] created all of nature, and gave it to man as a gift, to serve man and his purposes forever.
  - Avant : [deity0_name] créa la nature et l'a donna à l'homme en cadeau, pour servir l'homme et ses desseins pour toujours.
  - **Après : [deity0_name] créa la nature et la donna à l'homme en cadeau, pour servir l'homme et ses desseins pour toujours.**

- `lesson`
  - EN : human beings alone are what give meaning to the universe
  - Avant : les êtres humains sont les seuls qui donne un sens à l'univers
  - **Après : les êtres humains sont les seuls qui donnent un sens à l'univers**

### NaturePrimacy

- `creation`
  - EN : [deity0_name] created nature, and placed man inside it, to act as part of [deity0_possessive] great breathing tapestry of life.
  - Avant : [deity0_name] créa la nature et mis l'homme à l'intérieur pour qu'il fasse partie de la grande tapisserie de la vie.
  - **Après : [deity0_name] créa la nature et mit l'homme à l'intérieur pour qu'il fasse partie de la grande tapisserie de la vie.**

- `story`
  - EN : We learned that the eternal growth of humanity is a path to hell; we must live in nature instead of consuming it.
  - Avant : Nous apprirent que la croissance éternelle de l'humanité était un chemin vers l'enfer ; nous devons vivre avec la nature au lieu de l'utiliser.
  - **Après : Nous apprîmes que la croissance éternelle de l'humanité était un chemin vers l'enfer ; nous devons vivre avec la nature au lieu de l'utiliser.**

## C. Mots des lieux (42)

Fichier `PlaceDef/Places.xml` (et Royalty pour Sophiamunda). Tous les chefs ennemis passent au masculin, ce qui rend juste chaque « le [foeLeader] » ; les armes de masse reçoivent leur article, comme en anglais.

| Lieu | Règle | Avant | Après |
|---|---|---|---|
| AturaStation | `place_massWeapon` | drones de soudage télécommandés | des drones de soudage télécommandés |
| Bagua5 | `place_community` | le chantier fortifiée | casse fortifiée |
| Bagua5 | `place_community` | l'usine de traitement des eaux de pluie | usine de traitement des eaux de pluie |
| Bagua5 | `place_community` | la ville de fer | ville de ferraille |
| Bagua5 | `place_job` | grattoir | ferrailleur |
| Boccocarro | `place_foeLeader` | hyperviseur de mine | superviseur suprême de la mine |
| Chelis | `place_job` | peau de lézard | écorcheur de lézards |
| Creticon | `place_massWeapon` | bombes chimiques | des bombes chimiques |
| Creticon | `place_massWeapon` | mécanoïdes piratés | des mécanoïdes piratés |
| Filson | `place_massWeapon` | bombes agricoles | des bombes agricoles |
| Filson | `place_massWeapon` | pulvérisation de pesticides militarisés | une pulvérisation de pesticides militarisés |
| Filson | `place_massWeapon` | lentille spatiale | une lentille spatiale |
| Ilwaba | `place_summary` | monde des ruines repoussé | monde de ruines reverdies |
| Iwamura | `place_powerCenter` | liaison a la station | passerelle de la station |
| Iwamura | `place_foeSoldiers` | policier véreux | vigiles privés |
| Kemia | `place_community` | centre-ville | ville basse |
| Kemia | `place_massWeapon` | bombes sales nucléaires | des bombes sales nucléaires |
| Kemia | `place_massWeapon` | bombes toxiques pénétrantes | des bombes toxiques pénétrantes |
| Lutuni | `place_job` | célébrité virtuelle | artiste virtuel |
| Novaroma | `place_community` | ville sur-élevée | ville surélevée |
| Novaroma | `place_powerCenter` | mégapole globale | palais de la mégapole |
| Novaroma | `place_massWeapon` | [SeismicDevice] | [seismicDevice] |
| Novaroma | `place_massWeapon` | bombes à fragmentation | des bombes à fragmentation |
| Novaroma | `place_foeSoldiers` | troupes d'infanterie | fantassins |
| Nuchadus | `place_community` | Lac de la ville de Caldera | village lacustre de la caldeira |
| Oubanyen | `place_job` | rassembleur | cueilleur |
| Oubanyen | `place_job` | chevreau | chevrier |
| Oubanyen | `place_foeLeader` | récolteuse d'arbres | récolteur d'arbres |
| Rhydell | `place_community` | capsule de cargo converti | capsule de cargo convertie |
| Rhydell | `place_foeSoldiers` | forces de l'ordre des deepcorps | agents des deepcorps |
| Rogia | `place_massWeapon` | ogives antimatière | des ogives antimatière |
| Rogia | `place_massWeapon` | travailleurs mécanoïdes télécommandés | des travailleurs mécanoïdes télécommandés |
| Rogia | `place_foeLeader` | bureaucratie corrompu | bureaucrate corrompu |
| Wavia | `place_massWeapon` | un appât [seaBeast] | un [seaBeast] appâté |
| Wavia | `place_foeLeader` | amiral baleinier | grand amiral baleinier |
| Wavia | `seaBeast` | Wavian léviathan | léviathan de Wavia |
| Xanides | `place_massWeapon` | charge de dynamite | des charges de dynamite |
| Xanides | `place_foeSoldiers` | troupes du corps des mines | soldats de la compagnie minière |
| Zoutera | `place_foeLeader` | roi défenseur | roi aux défenses |
| Zoutera | `place_foeSoldiers` | guerriers défenseurs | guerriers aux défenses |
| Zoutera | `megaFauna` | ankylosaure | ankylosaures |
| Sophiamunda | `place_job` | servante | serviteur |
