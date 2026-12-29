# Vérifications en jeu

Ce qui demande l'affichage réel : débordements, rendu des menus, accords qui dépendent du colon, textes générés. Les contrôles sont rangés **par écran du jeu**, pour tout passer en une ou deux sessions. Le test est fait par l'utilisateur, après déploiement (`Deploy-Mod.ps1`).

- Cocher `[x]` ce qui est vu et correct. Une fois la ligne cochée, la déplacer dans `Dette_historique.md` §3 (« Historique des vérifications en jeu »), avec la date.
- Un défaut vu en jeu : le noter sous la ligne, puis l'ouvrir dans `Dette.md` (§1 ou §2) ou dans un constat.
- Entre parenthèses : famille ou constat d'origine, et date de la traduction ou de la correction. Détail des corrections : [`Constats\`](Constats/README.md). Constats cités par un nom court :
  - « contrôles du 02-03/12 » : [`Constats_2026-12-02.md`](Constats/Constats_2026-12-02.md) et ses relais ;
  - « ancient 07/12 » (« ancient » → « ancien ») : [`Constats_ancient_ecartes_2026-12-07.md`](Constats/Constats_ancient_ecartes_2026-12-07.md) ;
  - « glossaire 07/12 » : [`Constats_glossaire_2026-12-07.md`](Constats/Constats_glossaire_2026-12-07.md) ;
  - « officiel 07/12 » : [`Constats_officiel_2026-12-07.md`](Constats/Constats_officiel_2026-12-07.md) ;
  - « cohérence 08/12 » : [`Constats_coherence_2026-12-08.md`](Constats/Constats_coherence_2026-12-08.md) ;
  - « void 08/12 » (« void » → « néant ») : [`Constats_void_2026-12-08.md`](Constats/Constats_void_2026-12-08.md) ;
  - « majuscules 08/12 » : [`Constats_majuscules_2026-12-08.md`](Constats/Constats_majuscules_2026-12-08.md) ;
  - « audit 08/12 » : [`Constats_audit_restes_2026-12-08.md`](Constats/Constats_audit_restes_2026-12-08.md) ;
  - « textes périmés, lots 1-2 » : [`Constats_attention_2026-12-08.md`](Constats/Constats_attention_2026-12-08.md) ; « lots 3 à 5 » : `Constats_attention_*_2026-12-08.md` (vpesentinel, wallmounted, aur, lot5) ;
  - « opérations à l'article indéfini », « termes 08/12 », « encodage réparé » : [`Constats_termes_a_valider_2026-12-08.md`](Constats/Constats_termes_a_valider_2026-12-08.md).
- Nouvelle vérification (fin de lot, `Methode.md` étape 7) : l'ajouter ici, dans l'écran où elle se voit.

Repris de `Dette.md` §3 le 09/12/2026 (liste par famille du 27/11 au 08/12).

## 1. Chargement et rapport de traduction

- [x] Chargement du pack en 1.7 (bloc `<v1.7>` de `LoadFolders.xml`) ; en 1.6 si elle est réinstallée (passage en 1.7, 06/12).
- [x] `TranslationReport.txt` après chargement : listes refusées, clés introuvables ; pas d'erreur liée à `DFP_TextPatch`, pas de « Duplicate » nouveau (contrôles du 02-03/12).
  - Rapport du 28/12/2026 (`TranslationReport-2026-12-28.txt`, comparé à celui du 23/12) : **bon** pour les doublons (aucun nouveau), les listes (aucune refusée) et les clés introuvables (contenu conditionnel : CE, compatibilités ; 230 lignes nouvelles, venues des mods réextraits depuis) ; aucune erreur `DFP_` dans `Player.log`.
  - **Corrigé le 28/12/2026, vérifié** : 40 opérations de patch (FrozenSnowFox Tweaks 19, VVE - Secondary Weapons 17, VPE Sensitivity 3, Walls are solid 1) étaient sans effet et sans erreur, le jeu lisant le `\n` d'un `xpath` comme un vrai saut de ligne.
  - Rapport `TranslationReport-2026-12-28b.txt` (après déploiement) : les 8 « Attach a… » ont disparu, les descriptions du Mule, du Chopper et du Humvee et les menus de FrozenSnowFox Tweaks et Walls are solid y figurent en français ; les textes nouveaux des mods mis à jour ne manquent plus. VPE Sensitivity (3) : pas visible dans le rapport, mais infobulles vues en français en jeu (28/12/2026). Aucun doublon nouveau. Clés introuvables nouvelles : contenu conditionnel (Vaccines avec Cell Cycle Acceleration, bouton Rimdex, mode de tir du Bunsen). Textes Keyed manquants : 103, tous de RimMarket (hors pack).
- [x] Écran de chargement : conseils officiels recopiés par Celsius (`tips.58` à `tips.88`) ; « Placement du monolithe du néant » de Loading Progress (Interface, 28/11 ; void, 08/12).

## 2. Démarrage d'une partie, scénarios, carte du monde

- [x] Liste des scénarios : « Bibliothèque ancienne » (Progression Scenarios, ancient 07/12) ; « Clan nausicaen » (Outland - Toxic Forest, Biomes 27/11).
- [ ] Geological Landforms : libellés de relief sur la carte du monde avec orientation (« côte », « crique », « (angle) », nord/est…), réglages et éditeur ; World Tech Level : réglage du niveau technologique à la création du monde, fenêtre d'ajout de factions (24/12/2026).
- [ ] LandingZone : fenêtres de recherche, préréglages, favoris (textes longs, boutons) ; Map Expander : fenêtre « Taille de la carte » (Biomes, 27/11).
- [ ] Carte du monde : 50 noms de points de repère de Vanilla Landmarks Expanded et mots `terrain_word` ; noms générés des vaisseaux ennemis, stations pirates et lieux de VGE2 (générateurs réordonnés pour le français : nom avant l'adjectif, « de » devant `[subject]`, deux règles `ship_prefix` vides ; accord des adjectifs et élision « de Alice » non garantis) (Odyssey, 29/11).
- [ ] Sites et quêtes de stèle de la faction « Vestiges des pionniers » (Aoba, textes 1.7, 06/12).
- [ ] Better Traders Guild : « navette des récupérateurs », « plateforme de contrebandiers » (Factions, 27/11).
- [ ] Xénotypes de Roo : scénarios (« Les Nomades minotaures », « La Tribu minotaure », « Les Bardes sabotés »…) ; noms générés de factions et de lieux minotaures et faes (« arène de le … » contracté) (lot A, 27/12).
- [ ] Playwright : fenêtre de l'éditeur (onglets, boutons « Ajouter une stat », « Attribuer les titres »), noms longs des éléments de scénario dans l'éditeur du jeu (« condition de victoire : vendre des objets à une faction »), phrases du résumé « {0} ont {1} de chances… » (Autres, 28/12).
- [ ] Mods de Det : noms générés, majuscules et élision : factions keshig (« Horde de … »), essaims (« Essaim d'… », élision faite par le jeu), clans nés-de-pierre (« Le clan de la Barbe »), noms de colons (« … Brisebière », « Zor 'Pince' … ») (lot B1, 28/12).
- [ ] T's Samurai Faction : noms générés (« Shogunat Loup », « Vallée de Akira » → élision faite par le jeu ?, surnoms d'animaux), titres (« grand shogun », « daimyo céleste ») ; scénario « Ronins errants » ; narrateur « Mifune l'Infortuné » (lot B3, 29/12).
- [ ] Rim-Gnoblins et Rim-Elves : noms générés de factions, colonies et personnages (majuscules au milieu, « les fosses où grouillent les… », « Le fief de… ») ; scénario « Un nouveau terrier » (lot C1, 29/12).

## 3. Menu Architecte et bâtiments

- [ ] HighTech : console et onglet Architecte (contrôles du 02-03/12).
- [x] Anima Wood : meubles et murs « … en bois d'anima » ; Fortress Industrial : « … en béton armé », « … en béton préfabriqué » (Biomes, 27/11).
- [ ] « toit anti-vide » (VGE, Complementary Odyssey) ; « pavement en béton » ; Dubs Bad Hygiene Expanded « ancienne baignoire » (glossaire 07/12, cohérence 08/12, Colons 27/11).
- [ ] Museums : les 3 enseignes de nouveau traduites ; une partie sauvegardée avec le libellé anglais perd une fois son choix d'enseigne (Construction, 27/11).
- [ ] Noms des tonneaux de Brewery (contrôles du 02-03/12).
- [x] [JPT] Open The Windows : noms des fenêtres (« baie vitrée ») et boutons « Ouvrir ou fermer », « Lumière », « Air », « Aération automatique » ; état « Fermée », « , mais aérée. » collé après « Fermée » (inclus le 09/12).
- [x] Images traduites (09/12) : panneaux muraux de VFE Props and Decor (petit et grand marquage, ex. « ARMURERIE », « CAFÉTÉRIA », « QUAI », lisibilité des mots tassés comme « CLIMATISATION ») ; enseigne de bibliothèque en ruine d'Alpha Books (6 variantes au hasard, aucune ne doit rester en anglais : si une variante anglaise apparaît encore, le jeu mélange les dossiers de `Graphic_Random`).
- [ ] VFE Props and Decor et VIE Memes, objets anciens : « ancienne cuisinière », « ancienne navette de largage », « ancienne balise de largage mécanoïde », « ancien établi de brassage » (libellés entiers dans le menu Architecte) ; onglet Santé d'un mécanoïde moddé : « capteur sonore gauche » (termes de la 4e PR, 27/12).
- [ ] Stoneborn - Yulespite : onglet Architecte « Malyule » ; Stoneborn - Cuisine : noms des variantes de bric-à-brac et de comptoirs (lot B1, 28/12).

## 4. Établis et recettes

- [ ] Talias Brewery avec Mushroom Beer : « faire fermenter du moût fongique en mushmost » (fût de fermentation), « préparer du moût fongique » (brasserie) ; sans Talias : « Boire du mushmost », fermentation au baril (Processor Framework) (Production, 27/11).
- [x] VCE Stews : recettes « cuisiner un ragoût » (cohérence 08/12).
- [ ] Medical Expansion - Vaccines : recettes « fabriquer 5 … » et « par lots », « fiole » (Médecine 29/11, termes 08/12).
- [ ] Epochs : tour de potier, âtre à suif, zone de golémancie (libellés des tâches et des recettes) ; Megafauna Bestiary : recettes à noms composés longs (« brasser une potion de foie de sanglier infernal ») (lot A, 27/12).
- [ ] Stoneborn - Cuisine : recettes du four nain, de la marmite et du gril (« cuire de la farine en pains de roche »), description « Transforme… » (lot B1, 28/12).
- [ ] Fabricateur avancé (Glittertech) : recettes « façonner … », cycles et énergie stockée requise ; Biological Warfare : réplicateur de virus, analyseur d'antigènes (lot B2, 29/12).
- [ ] Foyer irori et chaudron d'extraction : recettes « cuisiner des dangos », « extraire de la bioferrite » (lot B3, 29/12).

## 5. Onglet Santé et opérations

- [ ] Liste des opérations et barre de tâche du chirurgien : « installer un… », « retirer une… », « Installe un… », « Retire une… » ; féminins élidés (« une IA auxiliaire », « une armure sous-cutanée », « une oreille ») ; Alpha Implants « tripointes à distance » (opérations à l'article indéfini, 08/12).
- [ ] Grands singes (secundus, tertius, quartus) et grands lézards (griffes) (officiel, 07/12).
- [ ] « poing » des mains MSE2 (contrôles du 02-03/12) ; Integrated Implants : « (gauche) / (droit) » et « (droite) » au féminin (Médecine, 29/11).
- [ ] Vaccines : maladies inventées (Kindred-Dick, Hansen-Kampff, Voight-Bernstein = nom propre seul ; « fièvre de New Resch », « oripathie » ; necroa inchangé) ; objets « vaccin (X) », « nanovaccin (X) », « archovaccin (X) » ; ordre de `TargetA` / `TargetB` dans l'ordre d'administration ; noms provisoires des recherches (« immunologie de base »…) (Médecine, 29/11).
- [ ] More Useful Injection : noms « potentiel : … » en minuscules (Médecine, 29/11).
- [ ] Spacer Pack 2 : blessure « arrachement » (skipwound, raccourci) (Équipement, 28/11).
- [ ] Epochs - Golems : opérations sur un golem (« insérer un booster d'attaque », « désactiver et démonter ») (lot A, 27/12).
- [ ] Glittertech, Battle Meds, Biological Warfare : opérations « installer une peau en or », commandes « S'injecter un vaccin (grippe) », « S'administrer une injection d'adrénaline » (lot B2, 29/12).
- [ ] Nice Health Tab : libellés courts autour de la silhouette, fenêtre des chances de réussite (lot C1, 29/12).

## 6. Fiches d'information (objets, créatures, armes, véhicules)

- [ ] Fiche d'un mécanoïde : stats EBSG « mécas × / + », lignes « Décalage par rapport au méchanitor » / « Facteur du méchanitor » (contrôles du 02-03/12).
- [ ] Jauges des tourelles : « Nombre de tirs avant le changement du canon », « Chemfuel » (officiel, 07/12) ; Sunset Technology 3 : panneau des modules de tourelle, noms internes des armes de tourelle (`Gun_XYH155_cy`…) laissés tels quels (Équipement, 28/11).
- [ ] Noms d'armes d'Ancient Urban Ruins dans la fiche et le journal de combat (textes périmés, lot 4, 08/12) ; « sans douille » (Caseless) dans DMS Expedition et Cinders (Aoba, 27/11).
- [ ] Noms des armes uniques et des armes conscientes (contrôles du 02-03/12) ; arme unique au trait « inscriptions du néant » (VWE : « … du néant ») (void, 08/12) ; Better Traders Guild : trait « incrusté d'argent » dans le nom des armes (Factions, 27/11).
- [ ] More Persona Traits : phrase des effets à l'impact (« À l'impact, l'arme Bladelink a {0} de chance de {1} {2}{3}. », morceaux « augmenter … chez », « le porteur / la cible ») ; noms d'armes Bladelink générés (règles officielles reprises, ajouts du mod en « [verber] de [noun] ») (Équipement, 28/11).
- [ ] Méchas DMS nommés en minuscule dans les fiches (« arquebusier », « noctule ») (Aoba, textes 1.7, 06/12).
- [ ] Descriptions sur deux paragraphes de Wall-mounted Turrets ; couleurs `<color>` des descriptions de sacs de Spacer Pack 2 ; lignes « Équipage / Carburant » colorées des descriptions RimThunder (UH-60, CH-53E, C-130) (Équipement 28/11, glossaire 07/12).
- [ ] Outland - Toxic Forest : noms et pluriels des animaux (« oiseaux-chevaux », « écureuils-renards »), plantes « toxi… », plats détox (Biomes, 27/11).
- [ ] Dragons Descent, Dragon Genetics, Void Dwellers : stades de vie et pluriels des dragons (« dragonnet bleu », « vieux dragon noir », « dragons d'or vénérables »), descriptions des statues et bannières (Médiéval, 24/12).
- [ ] Medieval Overhaul : noms des armes de renom (« Lame de Constantius »), titres et textes des tomes ornés et schémas anciens, noms des chevaliers d'Ulrik et des colonies, pluriels des personnages dans les lettres d'attaque, quêtes des repaires de cultistes, rubans Architecte rustiques (longueur) (Médiéval, 24/12).
- [ ] Add-ons de Medieval Overhaul : noms des armes arcaniques, des forges d'automates (« Creuset de Bthukor »), des colonies zahires et illanes ; quêtes de chasse (alps, daers, goules, webknechts…) ; lettres d'hébergement de Fantasy Biotech (accords « atteint(e), maintenu(e) » selon le nombre et le genre) (Médiéval, 24/12/2026)
- [ ] Botch_Job : noms des armes possédées, malédiction des profanés (lettres, ordres « Transmettre la malédiction »), pratiques de l'alchimie profane, quêtes de reliques (« Passagers incapables de déchiffrer. »), morts par type de dégâts accordées au genre (Médiéval, 24/12/2026)
- [ ] Biomes! (12 mods, 24/12/2026) : pluriels et petits des animaux (« petits de malichèvre », « chauves-oiseaux »), noms donnés aux animaux aquatiques et aux crabes, noms de sols et de champignons (longueur), noms des bêtes à parties numérotées dans l'onglet Santé.
- [ ] New Thrumbos! : écran du scénario « En compagnie du thrumbo... » (résumé avec la ligne « un thrumbo spécial au hasard, comme animal de compagnie », que le mod n'écrit qu'en japonais ; introduction en français seul) ; pluriel « thrumbos auroraux » (Biomes, 23/12).
- [ ] Hacking Expansion : statistiques de la cybercapsule (Équipement, 28/11) ; Celsius : stat « seuil d'inflammation » (raccourci) (Interface, 28/11).
- [ ] Véhicules : « boîte de transmission » dans les composants des véhicules DMS (cohérence 08/12) ; VVE Secondary Weapons : arbre d'améliorations d'un véhicule (contrôles du 02-03/12), trois descriptions de mitrailleuses latérales sans la citation de chanson (Véhicules, 28/11).
- [ ] Véhicules : « Blindage » et « Blindage de base » dans la fiche des pièces ; rôles « canonnier » (caravelle, frégate) et « mitrailleur » (Avro 504) ; boutons de tourelle en majuscule (relecture du 25/12).

- [x] Mâles et femelles adultes de mods : la femelle doit porter son nom (« jument » pour un cheval nordique ou de Divine Order, « brebis argentée » de Biomes!, « biche auravine »), le mâle le sien (« taureau ravelder », « mégacoq ») (24/12).
- [ ] Megafauna Bestiary : longueur des noms d'animaux et des stades d'affection (narcose, présence de l'alpha) (lot A, 27/12).
- [ ] Stoneborn - Cuisine : femelles et petits (« vache-roche », « poule cafard-taupe », « petit caillou ») (lot B1, 28/12).

## 7. Boutons, gizmos et infobulles

- [x] WVC Work Modes : bouton « travail des mécas » (18 caractères) dans la barre du bas (audit, 08/12).
- [ ] Capacités psychiques : libellés de plus de 22 caractères (limite du bouton) ; invocations de VPE Horaxian (« invoquer une horde d'horreurs métalliques », 41 car.) dans l'infobulle du pouvoir ; voies VPE sentinel renommées (Anima, Biohazard, Luminis ; « éclipse photophage » en condition et en météo) ; capacités renommées de Neurophage (Psycasts 28/11, textes périmés 08/12).
- [ ] VPE Arknights, Oripathy, Ragnarok Online : noms d'opérateurs et compétences latines de RO gardés ; préfixes « Talent 1 : », « Passif : » ; libellés de capacités longs gardés comme les autres voies (« Talent : restructuration non destructrice », « monde des ténèbres : oripathie ressuscitante ») ; statistiques abrégées (ATQ, VIT. ATQ, DÉF, PV) (Psycasts, 30/11).
- [ ] « Tir d'efficacité. » des tourelles VVE (textes périmés, lots 1-2, 08/12).
- [ ] Gérondif « utilise » dans la barre d'info du colon (DMS, Fortifications, RimThunder, CeleTech) (cohérence 08/12).
- [ ] Obelisk Control : boutons « Stabiliser... » / « Détruire... », compteur « Balises à fragment reliées : x/4 », délai de réactivation ; Cosmic Monoliths : « arrêter / activer l'autotéléportation » (sur deux lignes ?) (Anomaly, 28/11).
- [ ] Hacking Expansion : « Choisir le résultat de l'extraction », « Désigner pour extraction » (Équipement, 28/11).
- [ ] Allow Tool : « Transporter en urgence », « Achever », « Couper le mildiou » ; Bed Ownership Tools : lits communs, « Épingler », groupes d'attribution, repos de la mort automatique (Interface, 28/11).
- [ ] Simple Sidearms : gizmo « Armes » (sur deux lignes avant) ; Way Better Romance : bouton « Aventure » (Colons, 27/11).
- [ ] Aoba : boutons de recharge des plaques (`refillVerbKey`, `{0}` laissé nu : vérifier le rendu) (textes 1.7, 06/12).
- [ ] Véhicules : Vehicle Auto Parking (« Mémoriser », « Enregistrer la place. »), Sling Framework (« site d'héliportage », étapes d'héliportage), Spacer Vehicles (« char Superchief (bêta) ») (Véhicules, 28/11).
- [ ] Call A Trader : libellés de la console avec « Plateforme des marchands orbitaux » (4 à 5 caractères de plus que la limite) (Factions, 27/11).
- [ ] Breeding Ritual : bouton « Se réunir pour la procréation » (Idéologie, 28/11).
- [ ] Permits Reexamined : licences « appeler des médecins », « appeler un traumatologue » (Factions, 27/11).
- [ ] VPE : noms des voies (empathe, chronopathe…), « portail » (skipdoor), golems (constructs), descriptions officielles de Royalty, Ideology et Anomaly reprises quand VPE les recopie (Psycasts, 28/11).
- [ ] We Are United : menu « Proposer de rejoindre la colonie / les siens », bulles « Réussite / Échec\n{0} de chance » sur deux lignes ; Use Bedrolls : « Remballer le lit » (inclus le 09/12).
- [ ] As above, So below II : boutons « Descendre l'escalier », message « {0} n'est pas relié » ; Nice Inventory Tab : libellés abrégés (« Vit. d'att. », « Isol. froid »), « pour épingler » (lot C1, 29/12).

## 8. Onglets Travail, Recherche, Animaux, Emploi du temps

- [ ] Onglet Travail : recruteur de Hospitality « se lier d'amitié avec les visiteurs » (libellé, verbe, forme en cours) (glossaire 07/12) ; Allow Tool : colonne « Achever », « exécuteur » (Interface, 28/11).
- [ ] Onglet Recherche : recherches de ferny (Progression, 27/11) ; Aquariums : « nourrisseur automatique », « thermorégulation d'aquarium », nom du mod sans espace avant « ! » (Construction, 27/11).
- [ ] Research Commission : noms de recherche générés en français (onglet « Commandes », terminal, titres de quête « Contrat : … »), listes ajoutées (`Fields_Masculine`, `Fields_Feminine`, `Prefixes_Feminine`) lues sans erreur au rapport (Factions, 27/11).
- [ ] Animal Tab : filtres et colonne « dresseur » (Biomes, 27/11).
- [ ] Emplois du temps (Preset Work Schedules, Sleek Work Schedule Tab) : heures « {0}:00 » ; l'espace insécable devant « :00 » a été retirée à la main, à refaire si la typographie est relancée (Interface, 28/11).
- [ ] LFS UI Rethemed (23 mods, 24/12/2026) : sur chaque onglet du thème, regarder les en-têtes de colonnes, étiquettes et boutons (textes longs coupés ?) : Travail (attribution automatique, modèles, priorités horaires, pinceau), Animaux, Faune, Assignations (silhouette, teintures), Planning ; petites étiquettes d'état accordées au nom qu'elles qualifient (« Prête », « Verrouillée », « Détenue ») ; barre principale (date, réglages) ; fenêtre des sauvegardes ; paramètres de Core.
- [ ] Onglets de recherche « technologie avancée », « luciferium » et « guerre biologique » (lot B2, 29/12).
- [ ] Node Research : triomphes (fenêtre d'introduction, nom de l'ère dans « l'ère « … » compte … triomphes », onglet des réglages, infobulles) (29/12).

## 9. Idéologie et rituels

- [ ] Descriptions d’idéologies avec les mèmes de VME Memes et Alpha Memes, dans une idéologie nouvelle (les descriptions enregistrées ne changent pas) : « [lieu], [résumé], », « un grand monument, X, », fondatrice sans accord au masculin (24/12).
- [ ] Rôles générés dans l'ordre français (Genomist : « [secondPart] [firstPart] », « Moissonneur de gènes ») ; rôles d'idéologie de Space Services (Idéologie 28/11, Odyssey 29/11).
- [ ] VVE : mèmes (récits au passé simple, `memeAdjective_Fem`), préceptes et pensées (« rage au volant », « aérophilie », « appel de la mer »), niveaux au masculin (Véhicules, 28/11).
- [ ] Styles en minuscules (« astronomie », « nautien », « érotique ») ; style « Abri ancien » de VTE Variations ; tatouages en minuscules (Idéologie 28/11, ancient 07/12, Colons 27/11).
- [ ] Onglet « rituels » de Do The Rituals Yourselves ; Waymakers : cérémonies « première pierre », « inauguration de la ligne » (nom du rituel entre guillemets) ; Breeding Ritual : lettres de fin de rituel (Idéologie, 28/11).
- [ ] More Religious Origins : noms d'idéoligion (« Taoïsme … »), titres et divinités (« Norne du passé », « Dieu farceur »), rituel « cercle du brasier » (lot B3, 29/12).

## 10. Fiche du colon, humeur et relations

- [ ] Childhood Backstories : titres féminins, descriptions accordées par `{PAWN_gender ? … }` (une colonie et un enfant de chaque sexe) (Biotech, 27/11) ; titres d'historiques modifiés (cueilleur, garde, ambulancier) (officiel, 07/12).
- [ ] Intimacy (With Euterpe, With Rosaline, Socio Butterfly) : pensées accordées, statistiques longues (« multiplicateur de fréquence des amourettes ») (Colons, 27/11).
- [ ] Way Better Romance : traits féminins (« hétérosexuelle », « asexuelle (hétéro) »), infobulles d'orientation accordées par `{0_gender ? … }` ; `WBR.Repulsion08` sans `{0_objective}`, voulu (Colons, 27/11).
- [ ] Better Pyromania : paliers du besoin « feu », description du trait ; Strides : noms des jalons et lettre du jalon ultime (Colons, 27/11).
- [ ] Trait « antivax » (`{PAWN_gender ? Il : Elle}`) (Médecine, 29/11) ; Pregnancy Attitude : « Avoir un bébé : {0} % » (30 caractères pour 26) (Médecine, 29/11).
- [ ] Humeur : « marqueurs d'enclos à proximité » (VME Memes) (cohérence 08/12) ; pensées de pollution de Mort's Ideology et paliers de laboratoire (Idéologie, 28/11).
- [ ] Coiffures d'Erin (« Erin's - coupe au bol », noms propres gardés) (Colons, 27/11).
- [ ] Improved Need Indicator : raccourci « afficher le détail… » (« afficher le détail du besoin au survol de sa jauge ») (Options > Commandes) (encodage réparé, 08/12).
- [ ] Xénotypes de Roo : historiques accordés au genre (satyresse, faunesse, oikétis), chants mélodiques et leurs états, statistique « lien avec la nature » (lot A, 27/12).
- [ ] Stoneborn - Delights : états d'ivresse et de gueule de bois, commandes « S'injecter de l'alkahest », « Sniffer de l'épice rouge » (lot B1, 28/12).

## 11. Lettres, messages, quêtes et journal

- [ ] Achat d'un invité avec Hospitality et Storefront actifs : message « {colon} ({faction}) a acheté … pour … d'argent » (texte de Storefront, comme en anglais) ; sans Storefront : « Un membre de … a acheté … » (synchro des Keyed, 09/12).
- [ ] **Accord au genre dans la grammaire** (`RulePackDef`, `{RECIPIENT_gender ? … }`, confirmé par le code : `GrammarResolver.ResolveAllFunctions`, pas encore vu en jeu) : interactions de Romance on the Rim (« est resté·e un instant silencieux·se », « s'est endormi·e », « touché·e », « lui/elle aussi », formes « ·e »), éveil des Nés de la spirale (« rassuré·e »), interactions entre clones de Genderbending Corrupted Obelisk (`{INITIATOR_gender ? : e}`), journal de séduction d'Intimacy (« Émoustillé·e ») (toutes familles).
- [ ] Messages de mort accordés (« taillad… », électrocution) (officiel, 07/12).
- [ ] Medieval Trader Airships : lettre d'arrivée et nom du marchand (« La Chope rouillée, guilde ») ; DragonBond : noms des factions, colonies et codex vélonirs ; Van's Ogrok Xenotype : noms de famille (« Panse-de-Fer ») (Médiéval, 24/12).
- [ ] Quêtes : Better Beggars (à un et à plusieurs personnages, symboles `leLes`, `sPl`, `estSont`, `resterVerb`, `sesLeurs`, `{PAWNSALIVECOUNT_multiple ? … }` ; « mendiants poursuivis » ; lettres de trahison, de mort, d'arrestation) (Factions 27/11, contrôles 02-03/12).
- [ ] Quêtes Aoba : Ascension Megacorp, « raid d'avant-poste », prêt de colons (`slateRef` traduits à la main) ; lettres du groupe de boss (`DMS_Boss`, « Unité errante : [escortees0_label] ») ; traitement de documents (`[docType]`, `[docReason]`) (Aoba 27/11, textes 1.7 06/12).
- [ ] Orphanage and Daycare : longue description de la quête de garderie (`{lodgers0_gender ? un : une}`, `{asker_gender ? … }`) (Biotech, 27/11).
- [ ] Protocol Anomaly : rangs du syndicat (« exécuteur », « lieutenant des opérations »…), noms de quêtes réordonnés (« Signal de l'avant-poste », « Menace : les fanatiques »), lettres des quêtes d'invité ; Integrated Creepjoiners : lettres d'arrivée (« Un adolescent / Une adolescente approche »), noms sans article (« homme aux lames », « être aux crocs ») (Anomaly, 28/11).
- [ ] Void Universe : dialogues de fin, fenêtre de la console (échanges contre du plastacier) ; notes d'étude de l'obélisque dénaturé (Better Distress Call, Void Universe) (Anomaly 28/11, void 08/12).
- [ ] Lettres d'arrivée de Wander Joins Plus et Rescuee Joins Plus (« Passions : ») ; Dignified Departure (« a trouvé la mort », « {1} a accueilli {0} ») ; Intimacy : lettres de ponte et d'éclosion (Colons, 27/11).
- [ ] Repair Hubs : lettre de mutation (`{1}` retiré, « son corps ») (Construction, 27/11) ; Letter Permanent Injury : ordre `{2} de {0} {1}` (Médecine, 29/11).
- [ ] Récompenses de rituel : lettres de New Ritual Reward et More Ritual Rewards (Idéologie, 28/11).
- [ ] « capsules de largage » dans les lettres de VGE 2 ; messages de Vehicle Framework qui nomment le véhicule (`{0_labelShort}`) (glossaire 07/12, textes périmés 08/12).
- [ ] Odyssey : Holo-IA (sigles développés laissés en anglais, voix de chaque persona) ; formes « {0} » sans accord (« est en vol », « fait l'objet d'un remplacement automatique ») ; anglais fautif repris tel quel (label identique pour VGE_ShatteredAsteroid et VGE_GiantAsteroid, descriptions copiées de VGE_MechanoidInformationSpire, « board the gravjumper » traduit « aborder le vaisseau ennemi ») (Odyssey, 29/11).
- [ ] Comps du rituel de lancement de vaisseau (GravTech, Compact Workbenches, VGE) (contrôles du 02-03/12).
- [ ] Psycasts : 90 invocations de mechs de Mechanitor Sentinel (« Pirate une lointaine usine mécanoïde… ») (Psycasts, 28/11).
- [ ] Simple Warrants : onglet Primes, création d'une prime (alignement des montants), quêtes « Prime sur … » et motifs ; messages de mort « {PAWN_gender ? … } » de Roo (lot A, 27/12).
- [ ] Control Spine : quête de l'installation occupée (titre « Chasser le Chœur de la Nuit de … », description, site) ; Cinders : appels de détresse radio et nom suivi de « (… jours restants) » (29/12).
- [ ] Buzzers et Keshig : salutations de faction par la console (lot B1, 28/12).

## 12. Réglages des mods (Options > Réglages des mods)

- [ ] EPOE Forked : réglages et conseils (contrôles du 02-03/12).
- [ ] Vehicle Framework (Progression) : « Sûr » dans les réglages de patch (cohérence 08/12).
- [ ] New Ritual Reward, Landing Zone (ancient 07/12) ; Caravan Item Selection Enhanced : boutons des réglages d'onglets (dépassements de 1 à 5 caractères) (Biomes, 27/11).
- [ ] RimForge : format `Libellé :Description` découpé sur `:` (espace insécable en fin de libellé) (Construction, 27/11) ; Power Priority : sans tirets longs (« Gestion de l'énergie : », « Délestés (critique : …) ») (Production, 27/11).
- [ ] Textes longs : Loading Progress, Modern Notifications, Pawn Editor (Interface) ; Sling Framework, VVE Raid (« RimThunder : reconstitution 39-45 ») (Véhicules) ; Psycasts² (paliers Éveillé / Éclairé / Illuminé / Transcendant, cartes d'éveil, fenêtres raccourcies) (Psycasts) ; Breeding Ritual, Genderbending Corrupted Obelisk, Void Universe, Intimacy (28/11).
- [ ] Fortified : compagnies de DMS Ancient Corps (« Équipe antichar ») affichées telles quelles, majuscule gardée ; sinon les passer en minuscule et retirer `Fortified.CompanyDef` de `$capsTypes` dans `Audit-Dette.ps1` (majuscules, 08/12).
- [ ] Giddy-Up : zones (glossaire, 07/12).
- [ ] Better Autocasting : mots-clés de noms de stockage (« enchant », « mend », « thrall », « construct ») gardés en anglais, le code les cherche tels quels (Psycasts, 28/11).
- [ ] RimSaves (fenêtre de sauvegarde : tri, aperçu, « Supprimer la sélection »), No Job Authors, Use Bedrolls, Raids For Me, Best Mix, Tending Takes Time : réglages traduits ; « {0} sélectionnées {1} » de RimSaves, sens de {1} non vérifié (inclus le 09/12).
- [ ] Manipulator Beam Emitter : réglages (libellés longs « Charger capsules de transport et navettes ») (lot B2, 29/12).

## 13. Sans écran précis (à voir quand ça se présente)

- [ ] Progression : survol des recherches et des menus de ferny, rien de particulier (27/11).
- [ ] Visible Cybernetics et Integrated Implants : « An installed crafter appendage… » / « An installed extra Hellclaw Arm… » répétés par l'anglais dans des descriptions d'autres objets, traduit fidèlement (Médecine, 29/11) ; messages de mise à niveau modulaire (trois formulations dans trois mods).
- [ ] Marketable Craftsmanship : titres d'affiches encore en anglais, à traduire (`Dette.md` §4, décision du 06/12).
- [ ] RimWorld of Magic Aetheric : titres et descriptions des grimoires et des manuels de combat, noms des rituels (don, rupture) et des rôles (chercheur du néant, chasseur de sorcières, maître d’exercice), réécrits pour le français ; journal des discours de don et de rupture, récits d’idéologie, inspirations, titres du codex (25/12/2026).
