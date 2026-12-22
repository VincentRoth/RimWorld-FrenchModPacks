# Relecture fine du français embarqué : mods de Mlie sans PR (21/12/2026)

Demande de l'utilisateur : relire plus finement les mods de Mlie de la collection « Mods au français intégré » (3853457832) qui n'ont pas fait l'objet d'une PR.

- **Périmètre** : la collection compte 104 articles. 56 sont publiés par Mlie (vérifié par l'auteur affiché sur la page de la collection), dont 41 ont une PR dans `PR\Suivi_PR.csv`. Il en reste **15**.
- **Méthode** :
  - mesure `Inventaire\Test-FrEmbarque.ps1 -Force`, sortie `Inventaire\work\fr_embarque\2026-12-21_mlie` ;
  - **lecture intégrale** des 13 petits mods (208 textes) ;
  - pour Apothecary et Hunterphage : toutes les entrées signalées par les indicateurs, plus 22 textes longs tirés au hasard dans chacun.
  - Termes vérifiés dans `Officiel.csv`.
- Rien n'a été corrigé ni modifié dans le registre : constats seulement, à décider avec l'utilisateur.

## Synthèse

| Mod | Textes | Couverture | Verdict du registre | Verdict proposé | Points principaux |
|---|---|---|---|---|---|
| Apothecary (Continued) | 945 | **85 %** (809/947, 805/805 au 12/12) | bonne | **mauvaise** | 138 textes non traduits (contenu ajouté depuis) ; noms restés en anglais ; contresens |
| Plasteel Surgery (Continued) | 67 | 98 % | bonne | **passable** | « plasteel » au lieu de « plastacier » (terme officiel) partout ; messages agrammaticaux |
| Use This Instead | 57 | 98 % | bonne | **passable** | traduction automatique visible, textes périmés, une clé au mauvais texte |
| [KV] Impassable Map Maker (Continued) | 33 | 100 % | bonne | **passable** | contresens (« Tour » pour *Round*), termes incohérents |
| The Price Is Right (Continued) | 16 | 100 % | bonne | **passable** | « moral » au lieu d'« humeur » (officiel) ; pensée « voyager » / « bon voyage » |
| Hunterphage Xenotype (Continued) | 967 | 84 % mesurés | bonne | bonne | manques : surtout des formes implicites ; 15 libellés de soin (*bandaged*, *tended*) |
| Animals Forage (Continued) | 3 | 100 % | bonne | bonne (1 terme) | « pingouin » : officiel « manchot » |
| Visual XML Patches | 23 | 100 % | bonne | bonne | « correctifs » et « patchs » mélangés, impératif et infinitif mélangés |
| [SYR] More Slaves (Continued) | 4 | 100 % | bonne | bonne | « commerçants » (officiel : marchands), mineur |
| Pawn Name Variety (Continued) | 2 | 100 % | bonne | bonne | `{0}%` sans espace insécable |
| Party Your F****** Ass Off (Continued) | 2 | 100 % | bonne | bonne | « Lancez la fête ici » : un menu s'écrit à l'infinitif (« Organiser une fête ici ») |
| Show Possible Materials | 2 | 100 % | bonne | bonne | « (Cliquer sur le bouton droit de la souris…) » long, juste |
| [XND] Memorable Auroras (Continued) | 2 | 100 % | bonne | bonne | rien |
| Bad Meat Category | 1 | 100 % | bonne | bonne | rien |
| Pass It Through The Window! (Continued) | 2 | 100 % | bonne | bonne | rien |

## Détail

### Apothecary (Continued), `mlie.apothecary` (inactif, hors inventaire)

- **Non traduit** (138 textes) : contenu ajouté depuis la traduction.
  - Répartition : 48 noms, 30 descriptions, 29 textes d'activité, 27 noms communs.
  - Exemples : chanvre d'ortie, seau de cendres, huile de maïs (FRMT), conversion de charbon de bois.
- **Laissés en anglais** :
  - noms du mod et de l'onglet : « Apothecary », « Tonics » ;
  - autres noms : « Sal ammoniac » (sel ammoniac), « Cinchona » (quinquina), « Ate Ginger » (état de santé).
- **Contresens** :
  - *withdrawal* rendu par « retrait » (officiel : sevrage) ;
  - *Smoke {0}* rendu par « Fumée {0} », un nom à la place du verbe ;
  - *Consuming {0}* rendu par « Consommant {0} » ;
  - *neck* d'une bouteille rendu par « cou » (officiel : goulot).
- **Forme des activités** :
  - « Boire {0}. » (15 textes) et « Prise {0}. » ;
  - forme officielle : « Boit du {0}. », « Prend du {0}. ».
- **Paliers de tolérance** : « petit / grand / massif ». Officiel : « insignifiante / forte / très forte ».
- **Majuscules** : 3 libellés commencent par une majuscule (« Tolérance à la jusquiame », « Sevrage de la jusquiame »…).
- **Prose** : les longues descriptions tirées au hasard sont bonnes (plantes, crèmes, teintures).

### Plasteel Surgery (Continued), `mlie.plasteelsurgery` (exclu du pack, famille Médecine)

- **Terme officiel** : « plasteel » partout, au lieu de « plastacier ».
  - Textes concernés : 12 textes d'activité « Réalisation d'une intervention chirurgicale au plasteel. », l'onglet de recherche « Chirurgie du plasteel », les descriptions.
- **Messages** :
  - « {0} a terminé avec succès {2} de {1}. » : il manque l'article ;
  - « {0} a bâclé le {2} de {1}. » : « le » devant un nom féminin (« la reconstruction faciale ») ;
  - « modification du corps » côtoie « modification corporelle ».
- **Libellés d'opération** : le texte après les deux-points est tantôt un nom, tantôt un verbe (« Réduction de la graisse », « Standardiser », « Féminisation »), avec une majuscule irrégulière.
- **Traductions littérales** : « perdre des livres » (*pounds*).
- **Forme des activités** : « Réalisation d'une laryngoplastie. » au lieu de la forme du jeu (« Réalise une laryngoplastie. »).

### Use This Instead, `mlie.usethisinstead` (hors inventaire)

- `UTI.notUsingLatestVersion` (*outdated*, court badge) contient la phrase longue de l'infobulle.
- **Textes périmés** : « Désabonnement de {0} avec Steam-id {1} » et « Echec de l'abonnement… avec Steam-id », alors que l'anglais est maintenant « ({1}) ».
- **Traduction automatique** :
  - « {0} est un module local, sautant la désinscription » ;
  - « Désabonné à {0} » au lieu de « Désabonné de » ;
  - « Modlist mise à jour, nécessitera un redémarrage » ;
  - « Sélectionner aucun ».
- **Forme** :
  - « Echec » sans accent, « steam » en minuscule, guillemets droits `"{0}"` ;
  - « Afficher les remplacements… » pour un état (*Showing*) ;
  - « Mise à jour de {0} mods » pour un bouton (*Update*) ;
  - « Version de mod installée » alors que les autres mods de Mlie écrivent « Version installée du mod ».
- La note de mise à jour 1.6.148 n'est pas traduite.

### [KV] Impassable Map Maker (Continued), `mlie.kvimpassablemapmaker` (hors inventaire)

- **Contresens** :
  - *Round* (forme) rendu par « Tour » : il faut « Rond » ;
  - *Smooth* / *Rough* (murs) rendus par « Fluide / Brute » : il faut « Lisse / Irrégulier ».
- **Libellés** :
  - *Default* rendu par « Défaut » (officiel : « Par défaut ») ;
  - « Plus petit » et « Agrandir » ne sont pas de même forme ;
  - *Cover Road and River* rendu par « Routes et rivières » : le sens « couvrir » est perdu.
- **Termes incohérents** :
  - la zone ouverte est appelée tantôt « zone ouverte », tantôt « zone dégagée », tantôt « zone centrale » ;
  - « Tampon de bordure », « Zone tampon sans toit » et « marge de bordure sans toit » désignent le même réglage ;
  - « tuile » et « case » sont mélangés (officiel : case).

### The Price Is Right (Continued), `mlie.thepriceisright` (exclu du pack, famille Factions)

- **Pensées** : *traveling* rendu par « voyager » (verbe) et *traveling well* par « bon voyage » (souhait). Il faudrait par exemple « en voyage » et « voyage confortable ».
- **Termes** :
  - « Bonus de moral » au lieu de « bonus d'humeur » (officiel : *mood* = humeur) ;
  - « la compétence « Négociateur » » : ce n'est pas une compétence du jeu (officiel : talents de diplomate).

### Hunterphage Xenotype (Continued), `mlie.hunterphagexenotype` (inactif, hors inventaire)

- La couverture mesurée (84 %) compte les formes implicites (`labelMale`, `labelFemale`, `labelPlural`, `labelNoun` : 137). La mesure du 12/12 donnait 98 %.
- **Vrais manques** : les 15 libellés de soin des blessures du mod (*bandaged*, *tended*).
- **Laissés en anglais** :
  - les 18 « Mote » : libellés techniques, non affichés ;
  - « katana », « shuriken », « zweihander » : noms d'armes, acceptables.
- Points mineurs : « la Bordure » pour *the rim* ; « {0} : {1} » au lieu de la forme officielle « {0} - {1} » ; paliers « léger / grave / critique » au lieu de « mineure / majeure / sérieuse ».
- La prose tirée au hasard est soignée : parchemins, armes, gènes.

## Conséquences à décider

1. **Registre** (`Inventaire\Francais_embarque.csv`) : passer Apothecary à `mauvaise` et Plasteel Surgery, Use This Instead, Impassable Map Maker, The Price Is Right à `passable`. Ces cinq mods quitteraient alors la collection « Mods au français intégré », qui ne prend que les `bonne`.
2. **Mods du pack** : Plasteel Surgery et The Price Is Right deviendraient passables. Selon la règle du 09/12, ils entreraient au pack (`Inclusions.csv`), à traduire en entier. Les trois autres sont hors inventaire, donc rien n'est à faire au pack.
3. **PR à Mlie**, comme pour les 18 mods du 21/12 : Apothecary (le plus gros chantier : 138 textes et des corrections), Plasteel Surgery, Use This Instead, Impassable Map Maker, The Price Is Right. Les petits défauts des mods `bonne` (manchot, espace insécable, infinitif) pourraient y être joints.
4. **Hunterphage** : la couverture mesurée tombe sous 95 % à cause des formes implicites. Selon la règle du 12/12, il ne serait plus retenu dans la collection. À trancher : garder la mesure sans les formes implicites, ou traduire les 15 libellés de soin par PR.

## Suite donnée (21/12/2026)

L'utilisateur a demandé des PR pour les 5 mods à revoir et pour les mods aux défauts mineurs. 11 PR sont préparées dans `PR\` (lot « 21/12/2026 (2) » de `PR\README.md`, lignes de `PR\Suivi_PR.csv`) ; les 4 mods sans défaut (Auroras, Bad Meat, Pass Window, Show Possible Materials) n'en ont pas.

- La relecture complète d'Apothecary (918 textes) a trouvé bien plus que l'échantillon : table de moulage rendue « tableau des sorts », recettes de moulage rendues « jeter un sort », élixirs calmant et apaisant confondus, unités inventées. Tout est corrigé dans la PR.
- Corrections apportées en cours de route aux formes d'ingestion : la forme neutre de l'officiel (« Boit {0}. », « Prend {0}. », « Fume {0}. ») convient à tous les genres, contrairement à « du {0} ». Les textes de Hunterphage pour le tabac étaient donc justes.
- **Reste ouvert** : le registre (`Francais_embarque.csv`) n'est pas modifié. Plasteel Surgery et The Price Is Right restent exclus du pack en attendant les PR. S'ils sont refusés ou tardent, les passer en `passable` les ramènerait au pack (`Inclusions.csv`).
