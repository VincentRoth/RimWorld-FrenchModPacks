# Méthode de travail

Comment une famille du pack est traduite, de l'inventaire à la synchronisation, et comment les décisions sont prises avec l'utilisateur. Les règles de langue sont dans [`Conventions.md`](Conventions.md), les termes dans [`Glossaire.csv`](Glossaire.csv). Ce fichier n'est pas déployé.

## Principe

- **L'utilisateur décide**, Claude prépare.
  - Les termes nouveaux, les changements de famille et les écarts avec la traduction officielle sont **proposés avec leur contexte et une recommandation**, puis appliqués après accord.
  - Quand l'utilisateur demande « a-t-on plus de contexte ? », Claude apporte ce contexte (texte anglais, mod, ce que fait l'objet, usages existants) au lieu de trancher.
- **Ne rien faire qui puisse être annulé** : on demande avant de déplacer un mod de famille, ou avant de traduire massivement avec un terme non validé.
- **L'officiel d'abord** : avant de décider d'une forme (majuscules, ponctuation, tournure), mesurer ce que fait la traduction officielle de Core et des DLC, puis l'inscrire dans `Conventions.md`.
- **Capitaliser** : chaque décision de l'utilisateur va dans `Glossaire.csv` (terme) ou `Conventions.md` (règle). Une règle qui n'est écrite qu'en conversation se perd.

## Étapes pour une famille

1. **État** : `Status-Translations.ps1 -Only <Famille> -Detail` donne les mods restants et leur volume. Pour choisir quoi traduire d'abord : `Priorite-Traductions.ps1` (textes que le jeu fige dans la sauvegarde, par catégorie : scénarios, quêtes, lettres et messages, noms générés, fichiers de mots ; journal à part, non figé).
2. **Extraction**, si un mod manque ou a changé : `TranslationExtractTool\extract.cmd <packageId>`. Relancer fusionne avec l'existant, ne jamais utiliser `--fresh` sans demande. Vérifier si le mod embarque déjà du français (`report.txt`). Après une réextraction : relire les entrées `Auto (clé renommée…` et `ATTENTION`, puis retirer les commentaires `Auto` relus (ils sont sinon retirés à l'extraction suivante). Ne pas réextraire pendant qu'une autre session modifie `out\`.
3. **Famille** : un mod isolé (hors série, hors auteur, hors add-on) dont les textes relèvent d'une autre famille est **proposé** au déplacement. Il n'est déplacé qu'après confirmation (voir `Inventaire\README.md`).
4. **Termes** (`Conventions.md` §0) :
   - relever les termes nouveaux du mod ;
   - chercher dans le glossaire, l'officiel (`Officiel.csv`, régénéré par `New-Officiel.ps1` après une mise à jour du jeu), nos traductions dans `out\` et les traductions [Fr] de référence ;
   - présenter le tout à l'utilisateur sous forme de tableau : terme, contexte, proposition, alternatives ;
   - inscrire les termes validés dans le glossaire avant de traduire.
5. **Traduction** :
   - remplir d'abord par l'officiel, `extract.cmd --fill-official <packageId>` (ou `all` ; `--dry-run --to <rapport.csv>` pour relire avant), puis par la mémoire de traduction, `extract.cmd --fill-tm <packageId>` (ou `all`). Relire les valeurs ; un texte à ne pas reprendre hors de son contexte va dans `Remplissage_exclusions.csv` (`source` = `officiel` ou `memoire`) ;
   - traduire le reste par lots, en suivant les conventions : `extract.cmd --export-todo <id1,id2>` écrit une feuille (une ligne par entrée, anglais et contexte au-dessus), `extract.cmd --import <feuille>` la recopie dans `out\` ;
   - accorder à la main les formes de PawnKind au pluriel et au féminin ;
   - accorder au genre du colon avec `{PAWN_gender ? … }`.
6. **Contrôle** :
   - `extract.cmd --check <dossier>` : longueurs, TODO restants, symboles ;
   - repasser la typographie française (`TranslationExtractTool\Fix-Typography.ps1`) ;
   - **relire face à l'anglais** les textes nouveaux ou modifiés (section « Relecture face à l'anglais ») ;
   - chercher les élisions ratées (« de » ou « que » devant une voyelle) ;
   - relever la dette : `Audit-Dette.ps1 -Only '<packageId1>,<Famille>'` (syntaxe `{X_gender ? … }` et raccourcis, termes écartés, majuscules, formes des PawnKind, accords au genre, descriptions de recherche, article des opérations, encodage cassé). Relire chaque cas du relevé (`Inventaire\work\Dette_releve.csv`) : corriger les vrais écarts ; ceux qui sont voulus vont dans `Dette_gardes.csv` avec leur raison (`-AddToKept -KeptReason '…'`, seulement quand tout le relevé est relu). Un relevé complet (sans `-Only`) après un changement de règle ; `-PruneKept` retire les entrées gardées qui ne sont plus relevées.
7. **Synchronisation** : `Sync-Translations.ps1 -Only '<packageId1>,<packageId2>'` (entre guillemets : sans eux, PowerShell en fait un tableau et refuse le paramètre) avec **seulement les mods touchés par le travail** (traduits, corrigés ou réextraits) : leurs dossiers sont recopiés, les autres restent tels quels (le calcul et les `LoadFolders.xml` restent complets). Synchronisation complète (sans `-Only`) seulement quand une règle de la synchro change (nouveau fichier de règles, priorités, `Defs_retirees.csv`) ou à la demande. Lire la fin de la sortie :
   - les clés communes traduites différemment sont listées dans `Inventaire\Cles_communes_a_harmoniser.csv`, à harmoniser ;
   - les paires de mods sans règle sont à soumettre à l'utilisateur (`Priorites_cles.csv`).
8. **Compte rendu** :
   - avancement de la famille ;
   - termes et choix soumis à approbation, avec leur contexte et une recommandation ;
   - ce qui n'est pas vérifié (le test en jeu est fait par l'utilisateur) : l'ajouter à `Verifications_en_jeu.md`, dans l'écran où il se voit (textes réécrits, accords, raccourcis, listes de mots ajoutées) ;
   - la note de la famille (bilan, termes, choix) va dans `Dette_historique.md` §5 ; seuls les points encore ouverts (termes à valider, `TODO` laissés, travaux reportés) vont dans `Dette.md` §4, « Points ouverts des familles traduites » ;
   - un test en jeu ou un diagnostic qui demande plusieurs passes : un constat daté dans `Constats\` (index `Constats\README.md`), clos une fois ses restes reportés dans `Dette.md` ;
   - commit du dépôt de `TranslationExtractTool\out\` (branche `traductions`), fait par Claude sans demande : `git add -A`, puis un commit « Traductions : <Famille> (<date>) » qui liste les mods touchés ; pas de push.
9. **Rapport de traduction du jeu** (après déploiement, par l'utilisateur ; le jeu l'enregistre sur le Bureau) : rattacher les erreurs aux dossiers `T/<code>` du pack. Sont attendues : defs introuvables et handles absents du contenu conditionnel (dépendance inactive, CE, defs retirées par un autre mod). Sont à corriger : listes refusées (« TranslationCanChangeCount »), handles faux sur une def chargée, textes reportés sur une autre def par une compatibilité (« Def has been renamed »). Méthode du 21/11/2026 dans `Dette.md`.

## Quand un terme ou une règle change

- **Terme** :
  - le remplacer partout dans `out\` (entrées traduites seulement, jamais les commentaires `EN:`) ;
  - vérifier le genre, l'élision, le pluriel et le féminin ;
  - mettre à jour le glossaire, puis synchroniser.
- **Règle** :
  - l'appliquer à tout `out\` si elle est mécanique (ponctuation, majuscules d'un type de texte), avec la liste des exceptions ;
  - sinon, la noter pour les traductions à venir, inscrire l'écart de l'existant dans [`Dette.md`](Dette.md) (avec l'estimation et la méthode de reprise), et proposer la reprise comme tâche à part.
- Avant une modification en masse, garder une copie des fichiers touchés, dans le scratchpad.
- Après une modification en masse :
  - vérifier que tous les XML de `out\` se chargent (`Sync-Translations.ps1` s'arrête sur un fichier invalide) ;
  - compter les entrées visées encore non modifiées ;
  - relancer `Audit-Dette.ps1` : une correction par valeur exacte peut manquer une entrée dont le texte a changé entre-temps (22/11 : 14 armes DMS restées en majuscule après le passage méca → mécha).
- Une nouvelle détection (terme écarté, nouvelle règle) s'ajoute à `Audit-Dette.ps1`, pas à un script jetable.

  Erreurs déjà rencontrées : groupes `$1` écrasés par une recherche intermédiaire dans un script Perl ; filtres `m.c` qui ne voient pas les lettres accentuées sur deux octets ; `-ne` insensible à la casse en PowerShell.

## Intégration d'un nouveau mod (12/12/2026)

Pour chaque mod candidat (classement de popularité `Inventaire\Popularite.csv`, mods patchés par le pack, demande de l'utilisateur). L'ajout d'un mod au pack et sa famille sont **décidés par l'utilisateur** ; Claude prépare l'évaluation et propose.

1. **Préalables** :
   - **Existence** : chercher s'il est déjà traduit (pack, `Inventaire\Francais_embarque.csv`, refus de `Inventaire\Popularite_refus.csv`).
   - **Version** : publication pour la version du jeu (`Version.txt`) ; sinon la collection reprendra une publication plus ancienne (`New-Collections.ps1`, « repli de version »). Préférer le fork maintenu (« Continued ») à l'original abandonné.
   - **Doublon** : pas de mod du pack qui fasse la même chose sous un autre nom (cas Roads of the Rim / Rails and Roads of the Rim).
   - **Demande** : abonnés et abonnés aux traductions françaises (`abonnesTradFr` de `Popularite.csv`) pour départager.
   - **Téléchargement** : abonnement par l'utilisateur, ou, sans abonnement, miroir SteamCMD : `Inventaire\Update-Miroir.ps1 -Only '<ID Workshop>,<ID de la traduction tierce>'` (Claude peut le lancer, autorisation durable du 12/12/2026 ; dépendances et remplaçants Use This Instead suivis), ou une ligne dans `Miroir\ajouts.csv` pour qu'il y reste. Puis `Inventaire\New-Inventaire.ps1 -SkipMeasure` (scan du workshop, du miroir et des traductions tierces).
2. **Français embarqué** (registre `Inventaire\Francais_embarque.csv`, méthode du README de l'inventaire, « Relecture ») :
   - `.\Inventaire\Test-FrEmbarque.ps1 -Ids '<id1>,<id2>'` (Claude peut le lancer) : mesure de la couverture par l'extracteur (`Inventaire\work\mesures_hors`, jamais `out\` ; refaite si le mod a été mis à jour, ou `-Force`), indicateurs automatiques, `--check`, échantillon à relire (6 textes longs, 4 courts au hasard, tous sous 30) et lignes proposées pour le registre, dans `Inventaire\work\fr_embarque\<date>\` ;
   - verdict `bonne` / `passable` / `mauvaise` après lecture d'`echantillons.txt` et d'`entrees_signalees.csv`, proposé à l'utilisateur, puis inscrit par `Test-FrEmbarque.ps1 -Out <même dossier> -Verdicts <csv packageId;qualite;remarque>` (ligne mise à jour ou ajoutée, une par mod, même hors du pack) et `Inventaire\Update-FamilleFrEmbarque.ps1`.
   - **Bon et ≥ 95 %** : le mod n'entre pas au pack ; il rejoint la collection des mods au français intégré (`New-Collections.ps1 -Registry`). Fin.
   - **Bon mais incomplet** : à traduire en reprenant ses termes (`--fill-tm` ne les lit pas : les relever dans le glossaire si besoin). Avec un dépôt public, une PR à l'auteur est une alternative (piste des mods de Mlie, `Dette.md` §4).
   - **Passable ou mauvais** : inclus au pack (`Inventaire\Inclusions.csv`, règle du 09/12/2026), PR possible en parallèle.
3. **Traduction tierce** (`Inventaire\Traductions_tierces_cibles.csv`) :
   - **Reconnue** : vérifier qu'elle est listée (règle de nom : README du pack, « Ordre de chargement ») ; sinon corriger la règle de `New-Inventaire.ps1` (cas d'« Isekai RPG Leveling FR », 12/12/2026). Notre pack se charge ensuite après elle (`loadAfter`), après `Sync-Translations.ps1 -AboutOnly`.
   - **Complétude** : version visée (1.6 ou plus) et volume comparé au mod ; puis, une fois le mod extrait, `extract.cmd --compare-ref <id> --ref <ID Workshop>` clé à clé (section suivante).
   - **Qualité** (et couverture réelle) : `Test-FrEmbarque.ps1 -Ids '<cible>' -Ref '<cible>=<packageId de la traduction>'` (mêmes indicateurs et échantillon, français lu dans la traduction : dossiers de sa version la plus récente, ou ceux qui visent la cible dans un megapack). Verdict noté dans `Dette.md` §4 (les traductions tierces ne vont pas au registre).
   - **Priorité** : sans traduction > traduction partielle, dépassée ou mauvaise > traduction tierce à jour et bonne (on la traduit quand même pour la cohérence, mais plus tard). La traduction tierce reste une référence, lue après notre traduction ; elle est citée en crédit dans le compte rendu.
4. **Nature des textes** (pèse sur la priorité et sur ce qu'on annonce) :
   - textes figés dans la sauvegarde (scénarios, quêtes, noms générés) : `Priorite-Traductions.ps1 -Mod <id>` après l'extraction ;
   - patchs `PatchOperation` en C# et textes générés par le code : hors de portée de l'extracteur (`report.txt`), à signaler ;
   - textes peints dans les images : `TextureTextScan\` ;
   - fichiers de mots (noms propres) : à garder en anglais ou non (`Inventaire\Textes_gardes.csv`).
5. **Liens avec le pack** :
   - **add-ons** : ils suivent la famille du mod parent ;
   - **patchs** : mods du pack que le nouveau mod patche (clés réparties « O avec P » / « O sans P » par la synchro) et mods du pack qui le patchent (relevé du 12/12/2026 : textes que nos traductions y ajoutent déjà) ;
   - **incompatibilités** (`incompatibleWith`) et clés communes au texte anglais différent (`Inventaire\Priorites_cles.csv` si un choix est nécessaire).
6. **Famille** : série ou auteur d'abord (`$series` de `New-Inventaire.ps1`), sinon le thème principal de ses textes (lire la description, pas seulement le nom). **Proposée à l'utilisateur**, puis une ligne dans `Inventaire\Choix_familles.csv` (indispensable pour un mod téléchargé mais inactif, sinon il n'entre pas dans l'inventaire), `New-Inventaire.ps1 -SkipScan -SkipMeasure`, `Export-Families.ps1`, `Sync-Translations.ps1 -AboutOnly`.
7. **Extraction** : `.\Update-Extractions.ps1 -Apply` (le mod est « jamais extrait » ; l'état de l'extraction est enregistré pour la maintenance). Lire `report.txt` (avertissements, patchs C#, français embarqué).
8. **Traduction** : étapes 4 à 6 d'une famille : termes nouveaux proposés et validés d'abord (`Conventions.md` §0), `--fill-official` puis `--fill-tm --tm-global`, saisie, typographie, relecture face à l'anglais (section du même nom), `--check`, `Audit-Dette.ps1 -Only`. Puis comparaison avec la traduction tierce s'il y en a une.
9. **Publication** :
   - `Sync-Translations.ps1 -Only '<id>'` (complète si un dossier conditionnel change) ;
   - `New-Collections.ps1 -Family <famille>` (seuil de 50 % traduit ; ajoute aussi le pack de la famille s'il est publié) et `New-CollectionDescriptions.ps1 -Family <famille>` ;
   - `Inventaire\Update-FamilleFrEmbarque.ps1` si le mod est au registre ;
   - compte rendu et commit de `out\` (étape 8 d'une famille) ; points à voir en jeu dans `Verifications_en_jeu.md`.
10. **Suivi et sortie** : la maintenance hebdomadaire (section « Maintenance des mods ») suit ses mises à jour. Si l'auteur intègre plus tard un bon français (PR acceptée, relecture `bonne` ≥ 95 %), le mod quitte le pack (`Exclusions.csv`, retrait d'`Inclusions.csv`) et rejoint la collection des mods au français intégré (README de l'inventaire, « Tenue »). Commandes (première fois le 19/12/2026, Various Space Ship Chunk et Smarter Visitors) : `Test-FrEmbarque.ps1 -Ids '<id>' -Force` puis `-Verdicts` (le script remplace la remarque : rétablir l'historique), ligne du registre (`source` « PR acceptée », `pr` « acceptée <date> », `pack` « retiré du pack »), `Inclusions.csv` / `Exclusions.csv`, `New-Inventaire.ps1 -SkipScan -SkipMeasure`, `Export-Families.ps1` (un statut « : exclu » retire le mod de sa famille, règle du 19/12/2026), `Sync-Translations.ps1 -AboutOnly` (retire la ligne de `LoadFolders.xml` et `T\<code>`), `Update-FamilleFrEmbarque.ps1`, `New-Collections.ps1 -Family <famille>` et `-Registry`, `New-CollectionDescriptions.ps1 -Family <famille>` ; les collections Steam sont mises à jour par l'utilisateur. La traduction reste dans `out\` comme référence. Respecter les auteurs qui interdisent les rééditions : vérifier la description du mod avant l'ajout.

## Remplacer un mod de traduction tiers (21/11/2026)

Pour que l'utilisateur puisse désactiver un mod `[Fr]` d'un autre auteur, tous les mods actifs qu'il couvre doivent être traduits par le pack (ou couverts par Qux, ou embarquer leur propre français à jour).

1. **Cibles** : celles du mod de traduction (`IfModActive` de ses `LoadFolders*.xml`, dépendances, `loadAfter`), comme `Inventaire\New-Inventaire.ps1`, qui les liste dans `Inventaire\Traductions_tierces.csv` (cibles actives non couvertes, colonne `desactivable`). Les cibles absentes ou inactives sont notées dans `Inventaire\Mods_couverts_hors_pack.csv`, pour les ajouter plus tard au pack.
2. **Traduction** du mod cible, selon les étapes d'une famille. La traduction tierce reste une référence : on ne la lit qu'après.
3. **Comparaison** clé par clé avec la traduction tierce : `extract.cmd --compare-ref <packageId> --ref <ID Workshop de la traduction>` (détail dans `out\<packageId>\compare-ref.csv`) :
   - clés qu'elle seule traduit : vérifier dans le mod (dossiers de version, DLL) si ce sont d'anciennes versions ou un texte que notre extraction a manqué ;
   - `extraction ?` dans le CSV : le champ existe dans la def actuelle ; à vérifier dans le mod (22/11 : 40 textes de Research Reinvented réellement manqués, corrigé dans l'extracteur) ;
   - termes différents : relire les libellés courts. Ils révèlent les contextes manqués (21/11 : *sway* = balancement et non recul ; *belt* = « utilitaire », comme l'officiel).
4. **Bilan** : le mod de traduction est désactivable quand toutes ses cibles actives sont à 100 % (colonne `desactivable` de `Inventaire\Traductions_tierces.csv`, après `New-Inventaire.ps1 -SkipScan -SkipMeasure` ; vérifier aussi la colonne `autresApports`). Une entrée vide en anglais est laissée vide et comptée comme traduite (depuis le 21/11/2026).

## Relecture face à l'anglais

Ajoutée le 26/12/2026. L'audit voit les termes, la syntaxe et les majuscules, pas les contresens, les mauvais sujets ni les accords ambigus : de 0,3 à 1,3 % des textes longs au sondage du 26/12/2026.

- **Quand** : après le remplissage, la traduction et la typographie, avant `Audit-Dette.ps1` et la synchronisation. C'est une passe **séparée** de la traduction : relire pendant qu'on traduit laisse passer ses propres erreurs.
- **Feuille** : `.\Export-Relecture.ps1` (Claude peut le lancer, lecture seule de `out\`) écrit l'anglais et le français côte à côte dans `Inventaire\work\relecture\`, en trois parties : textes longs, courts recopiés automatiquement, autres courts. Par défaut, seulement ce qui a changé depuis le dernier commit de `out\` ; après le commit, `-Since HEAD~1`.

| Cas | À relire | Commande |
|---|---|---|
| Nouveau mod | tous les longs, tous les courts recopiés ; les autres courts seulement si leur sens dépend du contexte (nom ou verbe, objet ou action) | `-Only '<id>'` |
| Mise à jour | tout ce que donne la feuille ; d'abord « anglais modifié, français inchangé » | sans paramètre |
| Très gros mod (plus de 1 000 textes longs) | 300 longs au hasard, puis le reste si plus de 2 % sont fautifs (plus de 6 sur 300) | `-Only '<id>' -Sample 300`, puis `-Sample 100000 -Skip 300` |

- **Chercher** : sens, négation, sujet et objet, chiffres et symboles, accords, information ajoutée ou perdue, terme différent du glossaire.
- **Suite** : corriger les fautes sûres ; les termes à trancher vont à l'utilisateur. Un défaut qui revient est cherché dans tout le pack ; si c'est un terme, l'ajouter à la table `$pairRules` d'`Audit-Dette.ps1`.
- **Compte rendu** : nombre de textes relus et corrigés, et ce qui n'a pas été relu.

## Maintenance des mods (version du jeu active, 06/12/2026)

Les mods du pack sont mis à jour sur le workshop : leurs textes anglais changent, des textes apparaissent ou disparaissent. On ne réextrait que les mods changés depuis leur extraction, puis on ne traduit et ne synchronise que ceux-là. À faire chaque semaine, ou à la demande quand l'utilisateur voit une mise à jour.

0. **Miroir** : `.\Inventaire\Find-TraductionsFr.ps1` (nouvelles traductions françaises du Workshop vers `Inventaire\Traductions_fr_connues.csv`, douteuses à relire dans `Inventaire\work\traductions_fr\candidats.csv`), puis `.\Inventaire\Update-Miroir.ps1` (Claude peut lancer les deux) met à jour les mods non abonnés du miroir SteamCMD (`D:\Jeux\Rimworld\Miroir`) : traductions tierces, mods du pack non abonnés, dépendances, remplaçants Use This Instead. Les articles qui ne sont plus voulus sont listés dans `Miroir\a_retirer.csv` ; leur retrait (`-Prune -Apply`) attend l'accord de l'utilisateur.
1. **Repérage** (Claude peut le lancer, lecture seule) : `.\Update-Extractions.ps1` liste les mods de `Families.json` à réextraire, avec la raison : `mis à jour` (manifeste Steam installé différent de celui de l'extraction, lu dans `steamapps\workshop\appworkshop_294100.acf` ; date du fichier le plus récent pour un mod du dossier `Mods\`), `autre copie du mod` (l'extracteur prend maintenant une autre publication du même packageId), `extrait en <version>`, `jamais extrait`. L'état de chaque extraction est gardé dans `out\_maintenance\extractions.csv`, commité avec `out\`. Laisser Steam finir ses téléchargements avant : un mod téléchargé pendant son extraction serait incohérent (et l'extraction lit les fichiers que Steam veut remplacer : message « fichier de contenu verrouillé »).
2. **Réextraction** : `.\Update-Extractions.ps1 -Apply` (fusion, jamais `--fresh` ; 8 extractions en parallèle par défaut, `-Parallel`). Relevé par mod dans `Inventaire\work\maintenance\Maintenance_<date>.csv` (entrées, à traduire, EN modifiés, obsolètes), journaux à côté ; l'état n'est enregistré que pour les extractions réussies. Refuse de démarrer si une autre extraction tourne.
3. **Nouveaux mods** : si l'utilisateur a ajouté des mods, `Inventaire\New-Inventaire.ps1` (scan complet), familles à valider, `Export-Families.ps1`, puis l'étape 2 les extrait (`jamais extrait`).
4. **Remplissage** : pour chaque mod changé, `extract.cmd --fill-official <id>` puis `extract.cmd --fill-tm <id> --tm-global`.
5. **Traduction** des `TODO` (feuille : `--export-todo 'id1,id2'`), relecture des `ATTENTION` (anglais modifié : la traduction conservée est peut-être fausse), commentaires `OBSOLETE` : gardés dans `out\` (l'extracteur reprend leur traduction si la clé revient ou est renommée), jamais recopiés dans le pack (`Sync-Translations.ps1` les filtre depuis le 21/12/2026, décision de l'utilisateur ; remplace la suppression dans `out\` décidée le 19/12/2026 après Some more jobs). La colonne « obsolètes » du relevé compte toutes les marques présentes dans le mod, anciennes comprises, pas seulement celles de la réextraction. Mêmes étapes que pour une famille : termes nouveaux proposés d'abord, typographie, `--check`, `Audit-Dette.ps1 -Only`.
   **Relecture face à l'anglais** des textes traduits ou modifiés, avant la synchronisation (section du même nom) : `.\Export-Relecture.ps1` sans paramètre, tant que `out\` n'est pas commité.
6. **Synchronisation** des mods touchés seulement : `Sync-Translations.ps1 -Only 'id1,id2'`. Les dossiers conditionnels qui changent de répartition sont suivis par `-Only` depuis le 28/12/2026.
7. **Compte rendu** et commit de `out\` (« Maintenance <date> : <mods> »), comme l'étape 8 d'une famille. Noter les mods touchés dans `changelog_next_publication.md`, par famille, en trois groupes : « Ajout de », « Mise à jour de textes suite à la mise à jour du mod » (l'anglais du mod a changé) et « Mise en cohérence de textes pour » (nos propres reprises, y compris quand le mod a été mis à jour sans changement de texte). Un mod n'y figure qu'une fois : l'ajout l'emporte sur la mise à jour, qui l'emporte sur la mise en cohérence (décision de l'utilisateur du 30/12/2026).

## Passage à une nouvelle version du jeu (méthode suivie pour 1.6 → 1.7, 06/12/2026)

1. **Finir la version en cours** (familles en cours traduites, `out\` commité) : c'est l'état figé de l'ancienne version (1.6 : commit `be654c5e` de `out\`).
2. **Vérifier** `Version.txt` du jeu : tous les outils lisent la version qui y est (extracteur, `New-Inventaire.ps1` et son scanner, `Update-WorkshopIds.ps1`, `Update-Extractions.ps1`). Le jeu doit rester sur la nouvelle version pendant tout le passage.
3. **Figer le pack de l'ancienne version** : dans chaque famille, `T\` → `<ancienne>\T\` et bloc `<v<ancienne>>` de `LoadFolders.xml` vers ces chemins (fait pour 1.6, voir README du pack, « Versions du jeu ») ; régler `$GameVersion` en tête de `Sync-Translations.ps1` sur la nouvelle version. La copie figée est faite depuis une synchro **complète** (une synchro `-Only` laisse des fichiers périmés). L'utilisateur commite le déplacement à part.
4. **Inventaire** de la nouvelle version : mettre de côté `Inventaire\work\mesures` (mesures de l'ancienne version, sinon réutilisées) et `work\inventory.csv`, puis `New-Inventaire.ps1` (scan complet). Comparer à l'ancien inventaire : nouveaux mods (familles à valider, `Choix_familles.csv`), mods disparus ou devenus inactifs (gardés dans le pack), mods restés sur d'anciennes versions (`Exclusions.csv`), français embarqué dont la couverture a changé (`Inclusions.csv` après relecture, ou retour « à traduire »). Puis `Export-Families.ps1` et `Sync-Translations.ps1 -AboutOnly`.
5. **Réextraction complète** de tous les mods de `Families.json` (fusion) : boucle sur l'extracteur, 8 en parallèle, plusieurs heures (les ProgressionLESS prennent jusqu'à une demi-heure chacun ; Better Architect Menu plusieurs heures, ses passes de variantes s'enchaînent dans un seul processus). 8 : un cœur par extraction, 0,5 à 3 Go chacune (mesuré le 06/12/2026) ; ne pas dépasser 10 à 12, la mémoire devient juste quand plusieurs gros mods tournent ensemble. Le nombre est fixé au lancement : ne pas arrêter une boucle en cours pour le changer (les extractions déjà lancées repartiraient en double). Puis `.\Update-Extractions.ps1 -Init` (état de départ de la maintenance) suivi de `.\Update-Extractions.ps1 -Apply` (mods mis à jour pendant la réextraction).
6. **Références officielles** : `New-Officiel.ps1` (traductions officielles de la nouvelle version), puis `--calibrate` sur Core et les DLC : nouveau relevé de référence à noter dans `CLAUDE.md`.
7. **Tri** par famille (`Status-Translations.ps1`, ordre donné par `Priorite-Traductions.ps1`) : `--fill-official`, `--fill-tm all`, puis traduction des `TODO` et relecture des `ATTENTION` par lots de famille, avec les étapes habituelles.
8. **Synchronisation complète** une fois (la sortie de la nouvelle version remplace la copie de départ), contrôles, commit de `out\`. L'utilisateur déploie et teste le pack dans les deux versions.
9. **Retirer l'ancienne version** si elle n'est plus utile (fait pour 1.6 le 09/12/2026, avant la première publication : copie figée périmée, jamais publiée) : supprimer `<famille>\<ancienne>\` et le bloc `<v<ancienne>>` de chaque `LoadFolders.xml`, puis `Sync-Translations.ps1 -AboutOnly` (`About.xml` ne déclare plus que les versions restantes). Après une publication, retirer une version prive ses joueurs de la traduction : décision de l'utilisateur.

## Ce que Claude ne fait pas

- Rien dans le jeu, le workshop ou `Mods\` : `Deploy-Mod.ps1` est lancé par l'utilisateur. Le miroir SteamCMD (`D:\Jeux\Rimworld\Miroir`) est la seule source de mods où Claude écrit (téléchargements autorisés ; retraits sur accord).
- Pas de git ni de publication, sauf le commit du dépôt de `out\` à la fin de chaque famille (étape 8, décision de l'utilisateur du 28/11/2026).
- Pas de `--fresh` sans demande.
- Pas de déplacement de famille ni de terme structurant sans accord.
