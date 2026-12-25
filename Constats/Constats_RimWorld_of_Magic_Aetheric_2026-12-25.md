# Défauts relevés dans RimWorld of Magic: Aetheric (25/12/2026)

Mod : `torann.arimworldofmagic`, publication Workshop 3823345404, version 1.7, copie du miroir. Relevé fait en traduisant : lecture des XML et, où c'est indiqué, du code décompilé. **Rien n'a été vérifié en jeu.** Chemins relatifs à `v1.7\Defs\`. Aucun fichier du mod n'a été modifié ; rien n'a été signalé à l'auteur.

## 1. Défauts qui changent le jeu

### 1.1 Titres et descriptions de livres : symboles jamais définis

Fichiers `RulePackDefs\Books\TM_RulePacks_Grimoire_Namers.xml` et `TM_RulePacks_Grimoire_Descriptions.xml`. Une règle qui appelle un symbole inconnu ne peut pas être tirée : ces titres ne sortent donc jamais, et l'essentiel de la variété prévue est perdu.

| Symbole appelé | Lignes qui l'appellent | Ce qui existe | Correction proposée |
|---|---|---|---|
| `TM_randTopic_Magic` / `TM_randTopic_Might` | 39 / 32 | `subject_Magic` / `subject_Might` | ajouter `TM_randTopic_Magic->[subject_Magic]` et l'équivalent `Might` dans `TM_Book_Pools` |
| `TM_bookType` / `TM_teachingType` | 19 / 18 | `subject_bookType` / `subject_teachingType` | idem |
| `TM_bteachingType` (Namers, l. 197) | 1 | faute de frappe | `TM_teachingType` |
| `subject_tuple` | 74 | `subjectsTuple`, défini l. 126-128 et 241-243 | remplacer par `subjectsTuple` |
| `titleAuthoredTwoSubjects` (l. 20 et 149) | 2 | rien dans le mod (le jeu le définit dans ses propres règles) | renommer les règles des l. 82-94 et 201-213, écrites sous le commentaire « Authored, two subjects » mais nommées `titleAuthoredOneSubject` |
| `precis_synonym` (Descriptions, l. 551-552) | 2 | défini par le jeu dans un paquet non inclus | recopier les règles `precis_synonym` de Core |
| `titleAuthored` (l. 16 et 145) | 2 | rien ; même appel sans définition dans Core | retirer la règle |

**Paquet manquant.** `TM_Namer_CombatTechniques` (l. 137) inclut `ArtNameUtility` mais pas `TM_Book_Pools`, où se trouvent toutes les listes `…_Might`. Même `TM_randAdjective_Might`, `TM_randNoun_Might` et `TM_randTheme_Might`, pourtant définis, lui sont donc inconnus. Correction : ajouter `<li>TM_Book_Pools</li>` à son `<include>`.

Les symboles manquants sont déjà absents de la version d'origine (1201382956).

**Dans notre traduction** : les symboles sont définis dans nos listes, et les listes `…_Might` sont recopiées dans `TM_Namer_CombatTechniques` (247 règles). À garder même si l'auteur corrige : au pire, des règles en double.

### 1.2 Mème « Transcendant » : quatre récits d’idéologie inutilisables

`Ideology\MemeDefs\TM_Memes.xml`, l. 104, 107, 109 et 110 (`intro`, `victory`, `setup`, `story`) : `[diety0_name]` et `[diety0_type]` au lieu de `[deity0_name]` et `[deity0_type]`. Symboles inconnus, donc règles jamais tirées. Notre traduction utilise la bonne orthographe.

### 1.3 Mal du mana : la lettre n'est jamais envoyée

`GameConditionDefs\GameConditions_Arcane.xml`, l. 78 : un `letterText` est rédigé, mais `IncidentWorker_ArcaneSickness.TryExecuteWorker` (code lu) applique l'affection et se termine sans envoyer de lettre. Le joueur n'est averti que par l'état de santé. De plus, si aucune personne touchée n'est mage, l'événement est compté comme réussi sans rien faire.

## 2. Chiffres et descriptions contradictoires

| Endroit | Constat |
|---|---|
| Armoiries de la mort, golem creux : `GolemDefs\TM_HollowGolemUpgradeDefs.xml` l. 331, `Recipes_HollowGolem.xml` l. 765 | délai annoncé -8/16/24 %, mais `cooldownModifier` vaut -0,12 par niveau (les armoiries arcaniques, à la même valeur, annoncent -12/24/36 %) |
| Même objet, `Recipes_HollowGolem.xml` l. 767 | « Processing: -[5%/10%/15%] » dans la recette, « +[15%/30%/45%] » dans l'amélioration (valeur du def : -0,15 par niveau) |
| Méca-golem, `GolemDefs\TM_MechaGolemUpgradeDefs.xml` l. 67 | « -[.3c,.5c,.6c]% » : mélange de cases par seconde et de pourcentage |

## 3. Fautes d'anglais

Sans effet sur le jeu, à transmettre en lot.

| Fichier | Ligne | Texte | Attendu |
|---|---|---|---|
| `Ideology\MemeDefs\TM_Memes.xml` | 75 | trascendent | transcendent |
| idem | 102 | weilders | wielders |
| idem | 104 | ferver | fervor |
| idem | 109 | dispare ; « his » / « him » pour le fondateur | despair ; `[founder_possessive]`, `[founder_objective]` |
| idem | 117 | unforseen | unforeseen |
| idem | 236 | burned byunchecked mages | burned by unchecked mages |
| idem | 242 | requires Containing | requires containing |
| `Ideology\PreceptDefs\TM_Precepts_MageOpinion.xml` | 38 | abhore | abhor |
| idem | 134 | abberation | aberration |
| idem | 177 | trimph | triumph |
| idem | 681, 956 | deprevation | deprivation |
| idem | 1001 | emprisoned | imprisoned |
| `Ideology\Rituals\TM_Ritual_Thoughts.xml` | 13, 14, 27, 41, 42… | severence (8 fois) | severance |
| idem | 110 | dispair | despair |
| idem | 136 | afront, henious | affront, heinous |
| `Ideology\Rituals\TM_RulePacks_Ritual.xml` | 22 | ascendence | ascendance |
| `Ideology\TM_ArcaneAristocracy.xml` | 294 | practise | practice (nom, en anglais américain) |
| `RulePackDefs\Books\TM_RulePacks_Pools.xml` | 257 | camraderie | camaraderie |
| `RulePackDefs\Books\TM_RulePacks_Grimoire_Descriptions.xml` | 598 | awizened | a wizened |
| `GameConditionDefs\GameConditions_Arcane.xml` | 238, 239 | Unformed used of mana ; deux points de suite | Unformed use of mana |
| idem | 255 | a dangerous mana tides | dangerous mana tides |
| `FactionDefs\Factions_Arcane.xml` | 14 | do not seem to dependent | do not seem to be dependent |
| `HediffDefs\Hediffs_Empath.xml` | 239 | is suppression the emotions of of | is suppressing the emotions of |
| `HediffDefs\Hediffs_MagicalImplants.xml` | 230 | afaceted | a faceted |
| `AbilityDefs\Abilities_TMagic_Apothecary.xml` et `Bridge\…` | 550 et 332 | is is below | is below |
| `AbilityDefs\Abilities_TMagic_Geomancer.xml` | 482, 499 | earthern | earthen |
| `TraitDefs\Traits.xml` | 1286 ; 2625 | telekineses ; is is known | telekinesis ; is known |
| `RecipeDefs\Recipes_Enchanting.xml` | 138 | raw raw magicyte | raw magicyte |
| `DamageDefs\TM_Damages.xml` | 581 | consumned | consumed |
| `GolemDefs\Body_Parts_Golems.xml` | 727 | automoton | automaton |
| `GolemDefs\TM_StoneGolemUpgradeDefs.xml` | 85 | stone chucks | stone chunks |
| `GolemDefs\TM_MechaGolemUpgradeDefs.xml` | 41 ; 126 | power grind ; mecha-golem golems fists | power grid ; mecha-golem's fists |
| `ThingDefs\Item_Resources.xml` | 66 | arcalluem | arcalleum |
| `ThingDefs\TM_Apparel.xml` | 1322 | disiple | disciple |
| `ThingDefs\Buildings_Summonable.xml` | 824 | continous | continuous |
| `ThingDefs\LearnAbility_Item.xml` | 439, 922 ; 3390 | lichs ; recepient | liches ; recipient |
| `ThingDefs\TM_Plants.xml` | 132 | pomonasyrrium | pomanasyrrium |
| `ColonyAtlas\ColonyAtlas_Defs.xml` | 427 | sapphire-inlaidstone | sapphire-inlaid stone |
| `Tutor\Concepts_Magic.xml` | 37 | magicitye ; liste a. puis c., sans b. | magicyte |
| `..\..\Languages\English\Keyed\TM_English.xml` | 1086 | required to to use | required to use |
| idem | 1168 | Adaption | Adaptation |
| idem | 1295 | per skillpoint | per skill point |

« Transmutate » (nom de capacité) est laissé de côté : c'est peut-être voulu.

## 4. Vérifié, sans défaut

- Discours de rupture et de don (`TM_Interactions_Speech.xml`) : `[praised]` n'est pas défini dans le mod, mais vient de `SpeechUtility`, bien inclus.
- Les 15 courbes d'animation (`VfxDef`) ressortent comme du texte à l'extraction ; ce sont des données, gardées telles quelles.

## 5. Suite

À transmettre à l’auteur sur décision de l’utilisateur : le §1.1 et le §1.2 tiennent en quelques lignes et rendent la variété prévue aux livres et aux récits.
