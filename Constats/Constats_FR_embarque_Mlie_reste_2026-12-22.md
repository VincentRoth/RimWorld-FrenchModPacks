# Mods de Mlie installés et jamais vus (22/12/2026)

- **Périmètre** : 133 mods `mlie.*` dans le workshop ; 25 n'étaient ni dans le pack, ni au registre, ni dans `PR\Suivi_PR.csv`, ni visés par une traduction tierce.
- **Méthode** : extraction de chaque mod, puis lecture complète des paires anglais / français (pas un échantillon). Mesures : `Inventaire\work\fr_embarque\2026-12-22_mlie_reste\`. Non testé en jeu.

## Rien à traduire (18)

Bad Can Be Good, Better Records Tab, Explosive Radius, Food Poisoning Stack Fix, Grab Your Tool!, Incident Person Stat, Just Put It Over There, Multi-Bed Royalty Patch, No Food Fights, No Ingredient List Limit, No Missing Gene Icons, Proximity, Random Cooldowns, Real Faction Guest, Squad UI Tweaks, Tooltips in Dev-mode, Transport Downed Pawns, Vanilla Textures Expanded - Save Our Ship 2.

- Food Poisoning Stack Fix : textes anglais écrits en dur dans la DLL (*Not poisoned*, *Safe*…), hors de portée d'une traduction.
- Incident Person Stat : son français n'est que dans le dossier 1.0 ; la DLL 1.7 n'appelle aucune traduction.

## Français embarqué (7, tous avec un dépôt `emipa606`) : verdicts

| Mod | Traduits | Absents | Verdict | Constat |
|---|---|---|---|---|
| Dungeon Pack | 193 | 33 | mauvaise | Descriptions et noms des 11 quêtes en anglais ; 11 noms de cartes dans `CustomMapDataDef` (type attendu : `QuestEditor_Library.CustomMapDataDef`), non chargés ; *barrel* « tonneau », *stock* « stock », *Training Warrior* « Formation de guerrier » ; « zeus bullet », « sunfire », « Lost Mercy » en anglais |
| More Thrumbos | 225 | 2 | mauvaise | *ginger* « gingembre » ou « roux » selon le texte, « veaux thrumbo au gingembre » ; *mysterious thrumbos pass* « Passe mystérieuse de Thrumbos » ; « œil gauche de l'archotech » ; « tout Rim » ; « Angry » en anglais |
| Ultratech Shades | 41 | 7 | mauvaise | *shades* (lunettes) « ombres » dans 6 libellés, « teintes » dans 2 descriptions ; *a psychic crush* « un coup de foudre psychique » ; *wearer's work* « travail d'usure » |
| Matrix Rimloaded | 23 | 19 | mauvaise | Les 8 pouvoirs et la voie psychique restent en anglais : fichiers dans `AbilityDef` et `PsycasterPathDef`, types attendus `VEF.Abilities.AbilityDef` et `VanillaPsycastsExpanded.PsycasterPathDef` ; *insane accuracy* « Précision de la folie » |
| Ivory and Jade Carving | 28 | 15 | passable | Textes justes ; absents : contenu Medieval Overhaul ; `jobString` au nom, « bande de jade » et « bracelet » pour le même objet |
| Realistic Human Sounds | 8 | 1 | passable | « Volume de femmes », « Jouer les sons blessés » ; l'absent est un message de réédition |
| TV is Educational | 2 | 3 | passable | Les 2 textes sont bons ; absents : succès Vanilla Achievements Expanded |

## Reste ouvert

- Fait le 22/12/2026 (accord de l'utilisateur) : 7 verdicts inscrits dans `Francais_embarque.csv` ; 7 PR préparées (409 textes revus, 49 ajoutés ; `PR\README.md`, lot du 22/12/2026 (3)).
- Envoi des PR par l'utilisateur ; test en jeu. Termes nouveaux validés le 22/12/2026 (`Glossaire.csv`).
- `Inventaire\work\inventory.csv` est périmé pour Dungeon Pack et Realistic Human Sounds (il vise encore les publications « [1.6] ») : à corriger au prochain `New-Inventaire.ps1`.
