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

Rien en attente (chargement et rapport contrôlés le 28/12/2026, voir `Dette_historique.md` §3).

## 2. Démarrage d'une partie, scénarios, carte du monde

- [ ] Geological Landforms : réglages et éditeur (24/12/2026).
- [ ] Carte du monde : noms générés des vaisseaux ennemis, stations pirates et lieux de VGE2 (générateurs réordonnés pour le français : nom avant l'adjectif, « de » devant `[subject]`, deux règles `ship_prefix` vides ; accord des adjectifs et élision « de Alice » non garantis) (Odyssey, 29/11).
- [ ] Sites et quêtes de stèle de la faction « Vestiges des pionniers » (Aoba, textes 1.7, 06/12).
- [ ] Xénotypes de Roo : scénarios (« Les Nomades minotaures », « La Tribu minotaure », « Les Bardes sabotés »…) ; noms générés de factions et de lieux minotaures et faes (« arène de le … » contracté) (lot A, 27/12).
- [ ] Playwright : noms longs des éléments de scénario dans l'éditeur du jeu (« condition de victoire : vendre des objets à une faction ») (Autres, 28/12).
- [ ] Mods de Det : noms générés, majuscules et élision : factions keshig (« Horde de … »), essaims (« Essaim d'… », élision faite par le jeu), clans nés-de-pierre (« Le clan de la Barbe »), noms de colons (« … Brisebière », « Zor 'Pince' … ») (lot B1, 28/12).
- [ ] T's Samurai Faction : noms générés (« Shogunat Loup », « Vallée de Akira » → élision faite par le jeu ?, surnoms d'animaux), titres (« grand shogun », « daimyo céleste ») ; scénario « Ronins errants » ; narrateur « Mifune l'Infortuné » (lot B3, 29/12).
- [ ] Rim-Gnoblins et Rim-Elves : noms générés de factions, colonies et personnages (majuscules au milieu, « les fosses où grouillent les… », « Le fief de… ») ; scénario « Un nouveau terrier » (lot C1, 29/12).

## 3. Menu Architecte et bâtiments

- [ ] HighTech : console et onglet Architecte (contrôles du 02-03/12).
- [ ] Noms des tonneaux de Brewery (contrôles du 02-03/12).
- [ ] Stoneborn - Yulespite : onglet Architecte « Malyule » ; Stoneborn - Cuisine : noms des variantes de bric-à-brac et de comptoirs (lot B1, 28/12).

## 4. Établis et recettes

- [ ] Talias Brewery avec Mushroom Beer : « faire fermenter du moût fongique en mushmost » (fût de fermentation), « préparer du moût fongique » (brasserie) ; sans Talias : « Boire du mushmost », fermentation au baril (Processor Framework) (Production, 27/11).
- [ ] Epochs : zone de golémancie (libellés des tâches et des recettes) ; Megafauna Bestiary : recettes à noms composés longs (« brasser une potion de foie de sanglier infernal ») (lot A, 27/12).
- [ ] Stoneborn - Cuisine : recettes du four nain, de la marmite et du gril (« cuire de la farine en pains de roche »), description « Transforme… » (lot B1, 28/12).
- [ ] Fabricateur avancé (Glittertech) : recettes « façonner … », cycles et énergie stockée requise ; Biological Warfare : réplicateur de virus, analyseur d'antigènes (lot B2, 29/12).
- [ ] Foyer irori et chaudron d'extraction : recettes « cuisiner des dangos », « extraire de la bioferrite » (lot B3, 29/12).

## 5. Onglet Santé et opérations

- [ ] Onglet Santé d'un mécanoïde moddé : « capteur sonore gauche » (termes de la 4e PR, 27/12).
- [ ] « poing » des mains MSE2 (contrôles du 02-03/12) ; Integrated Implants : « (gauche) / (droit) » et « (droite) » au féminin (Médecine, 29/11).
- [ ] Vaccines : maladies inventées (Kindred-Dick, Hansen-Kampff, Voight-Bernstein = nom propre seul ; « fièvre de New Resch », « oripathie » ; necroa inchangé) ; objets « vaccin (X) », « nanovaccin (X) », « archovaccin (X) » ; noms provisoires des recherches (« immunologie de base »…) (Médecine, 29/11).
- [ ] Epochs - Golems : opérations sur un golem (« insérer un booster d'attaque », « désactiver et démonter ») (lot A, 27/12).
- [ ] Glittertech, Battle Meds, Biological Warfare : opérations « installer une peau en or », commandes « S'injecter un vaccin (grippe) », « S'administrer une injection d'adrénaline » (lot B2, 29/12).
- [ ] Advanced Bionics Expansion : libellés longs des opérations (« administrer un sérum de mécanites de renforcement de l'immunité ») (30/12).
- [ ] Bionic modularity : infobulle d'un module (« Emplacement occupé : », effets en liste), libellés longs des opérations (« installer un module queue tranchante monomoléculaire »), pourcentages de synchronisation des sous-personas, boutons de capacité (« piège anti-incendie », « éruption de mousse ignifuge ») (30/12).
- [ ] Mechanoid Repurposing : ordres du recycleur (« reconvertir : lancier (bras) »), nombre de cadavres dans la description après un changement du réglage « Cadavres », infobulles des implants, options du mod, noms des chimères (30/12).
- [ ] Lost Factory Mechanoids, Advanced Mechanoids : options du mod (libellés longs), stats « toucher en mêlée mécas + » et « vitesse mécas (facteur) » dans la fiche d'un mécanoïde, préceptes « Mécanisation » (30/12).
- [ ] Faction - Orbiters : noms des colons orbitaux au pluriel dans les lettres de raid, histoires des battleroïdes (accord au genre), bouton du faux signal mechbande (30/12).
- [ ] Mechanoid Invaders : état « toxine d'éventreur » (« Progression de la gestation : X % terminée »), lettre « Infiltrateur démasqué » (accord au genre) (30/12).
- [ ] A Dog Said... Animal Prosthetics 2 : libellés longs des opérations animales, réglage « Catégories de chirurgie animale » (XML Extensions) ; avec EPOE Forked, cœur et estomac « synthétiques » (30/12).

## 6. Fiches d'information (objets, créatures, armes, véhicules)

- [ ] Fiche d'un mécanoïde : stats EBSG « mécas × / + », lignes « Décalage par rapport au méchanitor » / « Facteur du méchanitor » (contrôles du 02-03/12).
- [ ] Jauges des tourelles : « Nombre de tirs avant le changement du canon », « Chemfuel » (officiel, 07/12) ; Sunset Technology 3 : panneau des modules de tourelle, noms internes des armes de tourelle (`Gun_XYH155_cy`…) laissés tels quels (Équipement, 28/11).
- [ ] Noms d'armes d'Ancient Urban Ruins dans la fiche et le journal de combat (textes périmés, lot 4, 08/12) ; « sans douille » (Caseless) dans DMS Expedition et Cinders (Aoba, 27/11).
- [ ] Noms des armes uniques et des armes conscientes (contrôles du 02-03/12) ; arme unique au trait « inscriptions du néant » (VWE : « … du néant ») (void, 08/12) ; Better Traders Guild : trait « incrusté d'argent » dans le nom des armes (Factions, 27/11).
- [ ] More Persona Traits : phrase des effets à l'impact (« À l'impact, l'arme Bladelink a {0} de chance de {1} {2}{3}. », morceaux « augmenter … chez », « le porteur / la cible ») ; noms d'armes Bladelink générés (règles officielles reprises, ajouts du mod en « [verber] de [noun] ») (Équipement, 28/11).
- [ ] Descriptions sur deux paragraphes de Wall-mounted Turrets ; couleurs `<color>` des descriptions de sacs de Spacer Pack 2 ; lignes « Équipage / Carburant » colorées des descriptions RimThunder (UH-60, CH-53E, C-130) (Équipement 28/11, glossaire 07/12).
- [ ] Outland - Toxic Forest : noms et pluriels des animaux (« oiseaux-chevaux », « écureuils-renards »), plantes « toxi… », plats détox (Biomes, 27/11).
- [ ] Dragons Descent, Dragon Genetics, Void Dwellers : stades de vie et pluriels des dragons (« dragonnet bleu », « vieux dragon noir », « dragons d'or vénérables »), descriptions des statues et bannières (Médiéval, 24/12).
- [ ] Medieval Overhaul : noms des armes de renom (« Lame de Constantius »), titres et textes des tomes ornés et schémas anciens, noms des chevaliers d'Ulrik et des colonies, pluriels des personnages dans les lettres d'attaque, quêtes des repaires de cultistes, rubans Architecte rustiques (longueur) (Médiéval, 24/12).
- [ ] Add-ons de Medieval Overhaul : noms des armes arcaniques, des forges d'automates (« Creuset de Bthukor »), des colonies zahires et illanes ; quêtes de chasse (alps, daers, goules, webknechts…) ; lettres d'hébergement de Fantasy Biotech (accords « atteint(e), maintenu(e) » selon le nombre et le genre) (Médiéval, 24/12/2026)
- [ ] Botch_Job : noms des armes possédées, malédiction des profanés (lettres, ordres « Transmettre la malédiction »), pratiques de l'alchimie profane, quêtes de reliques (« Passagers incapables de déchiffrer. »), morts par type de dégâts accordées au genre (Médiéval, 24/12/2026)
- [ ] Biomes! (12 mods, 24/12/2026) : pluriels et petits des animaux (« petits de malichèvre », « chauves-oiseaux »), noms donnés aux animaux aquatiques et aux crabes, noms de sols et de champignons (longueur), noms des bêtes à parties numérotées dans l'onglet Santé.
- [ ] New Thrumbos! : pluriel « thrumbos auroraux » (Biomes, 23/12).
- [ ] Hacking Expansion : statistiques de la cybercapsule (Équipement, 28/11) ; Celsius : stat « seuil d'inflammation » (raccourci) (Interface, 28/11).
- [ ] Véhicules : VVE Secondary Weapons : arbre d'améliorations d'un véhicule (contrôles du 02-03/12), trois descriptions de mitrailleuses latérales sans la citation de chanson (Véhicules, 28/11).
- [ ] Véhicules : « Blindage » et « Blindage de base » dans la fiche des pièces ; rôles « canonnier » (caravelle, frégate) et « mitrailleur » (Avro 504) ; boutons de tourelle en majuscule (relecture du 25/12).
- [ ] Megafauna Bestiary : longueur des noms d'animaux et des stades d'affection (narcose, présence de l'alpha) (lot A, 27/12).
- [ ] Stoneborn - Cuisine : femelles et petits (« vache-roche », « poule cafard-taupe », « petit caillou ») (lot B1, 28/12).

## 7. Boutons, gizmos et infobulles

- [ ] À revoir après redéploiement, textes raccourcis le 30/12/2026 : LandingZone (« Groupe OU », « Effacer », « Enregistrer... », onglet « Compartiments », deux lignes d'aide), Playwright (« Ne pas enregistrer », « Sans signal mécanoïde »), Breeding Ritual (« Ajouter la psychoprocréation »), Genderbending Corrupted Obelisk (« Réinitialiser »), Pawn Editor (« Modèle »), Do The Rituals Yourselves (« Impossible »).
- [ ] Capacités psychiques : libellés de plus de 22 caractères (limite du bouton) ; invocations de VPE Horaxian (« invoquer une horde d'horreurs métalliques », 41 car.) dans l'infobulle du pouvoir ; voies VPE sentinel renommées (Anima, Biohazard, Luminis ; « éclipse photophage » en condition et en météo) ; capacités renommées de Neurophage (Psycasts 28/11, textes périmés 08/12).
- [ ] VPE Arknights, Oripathy, Ragnarok Online : noms d'opérateurs et compétences latines de RO gardés ; préfixes « Talent 1 : », « Passif : » ; libellés de capacités longs gardés comme les autres voies (« Talent : restructuration non destructrice », « monde des ténèbres : oripathie ressuscitante ») ; statistiques abrégées (ATQ, VIT. ATQ, DÉF, PV) (Psycasts, 30/11).
- [ ] Hacking Expansion : « Choisir le résultat de l'extraction », « Désigner pour extraction » (Équipement, 28/11).
- [ ] Allow Tool : « Transporter en urgence », « Achever », « Couper le mildiou » (Interface, 28/11).
- [ ] Way Better Romance : bouton « Aventure » (Colons, 27/11).
- [ ] Aoba : boutons de recharge des plaques (`refillVerbKey`, `{0}` laissé nu : vérifier le rendu) (textes 1.7, 06/12).
- [ ] Véhicules : Vehicle Auto Parking (« Mémoriser », « Enregistrer la place. »), Sling Framework (« site d'héliportage », étapes d'héliportage), Spacer Vehicles (« char Superchief (bêta) ») (Véhicules, 28/11).
- [ ] VPE : noms des voies (empathe, chronopathe…), « portail » (skipdoor), golems (constructs), descriptions officielles de Royalty, Ideology et Anomaly reprises quand VPE les recopie (Psycasts, 28/11).
- [ ] We Are United : menu « Proposer de rejoindre la colonie / les siens », bulles « Réussite / Échec\n{0} de chance » sur deux lignes ; Use Bedrolls : « Remballer le lit » (inclus le 09/12).
- [ ] Mechanoid Upgrades : onglet « Améliorations », boutons de recharge et du caisson d'amélioration, noms longs des améliorations (« très grand blindage mécanoïde niveau A ») (lot C2, 29/12).
- [ ] Advanced Bionics Expansion : boutons raccourcis (« interface de l'IA », « interface du syntoniseur », « interface de reproduction ») (30/12).

## 8. Onglets Travail, Recherche, Animaux, Emploi du temps

- [ ] Onglet Travail : recruteur de Hospitality « se lier d'amitié avec les visiteurs » (libellé, verbe, forme en cours) (glossaire 07/12) ; Allow Tool : colonne « Achever », « exécuteur » (Interface, 28/11).
- [ ] Onglet Recherche : recherches de ferny (Progression, 27/11) (Construction, 27/11).
- [ ] LFS UI Rethemed (23 mods, 24/12/2026) : sur chaque onglet du thème, regarder les en-têtes de colonnes, étiquettes et boutons (textes longs coupés ?) : Travail (attribution automatique, modèles, priorités horaires, pinceau), Animaux, Faune, Assignations (silhouette, teintures), Planning ; petites étiquettes d'état accordées au nom qu'elles qualifient (« Prête », « Verrouillée », « Détenue ») ; barre principale (date, réglages) ; fenêtre des sauvegardes ; paramètres de Core.
- [ ] Onglets de recherche « technologie avancée », « luciferium » et « guerre biologique » (lot B2, 29/12).
- [ ] Complex Jobs : en-têtes des nouvelles colonnes de travail (« tailleur de pierre », « convertisseur », « apprivoiseur » : largeur), fiche du colon et tri (30/12).

## 9. Idéologie et rituels

- [ ] VVE : mèmes (récits au passé simple, `memeAdjective_Fem`), préceptes et pensées (« rage au volant », « aérophilie », « appel de la mer »), niveaux au masculin (Véhicules, 28/11).
- [ ] Breeding Ritual : lettres de fin de rituel (Idéologie, 28/11).
- [ ] More Religious Origins : noms d'idéoligion (« Taoïsme … »), titres et divinités (« Norne du passé », « Dieu farceur »), rituel « cercle du brasier » (lot B3, 29/12).
- [ ] Altered Carbon 2 : préceptes « enveloppes », « piles corticales », « enveloppe d'un autre xénotype » (longs) et texte d'idéologie d'Ouroboros (lot C2, 29/12).

## 10. Fiche du colon, humeur et relations

- [ ] Titres d'historiques modifiés (cueilleur, garde, ambulancier) (officiel, 07/12).
- [ ] Intimacy (With Euterpe, With Rosaline, Socio Butterfly) : pensées accordées, statistiques longues (« multiplicateur de fréquence des amourettes ») (Colons, 27/11).
- [ ] Strides : noms des jalons et lettre du jalon ultime (Colons, 27/11).
- [ ] Xénotypes de Roo : historiques accordés au genre (satyresse, faunesse, oikétis), chants mélodiques et leurs états, statistique « lien avec la nature » (lot A, 27/12).
- [ ] Stoneborn - Delights : états d'ivresse et de gueule de bois, commandes « S'injecter de l'alkahest », « Sniffer de l'épice rouge » (lot B1, 28/12).
- [ ] Altered Carbon 2 : fenêtres de modification d'une pile, de personnalisation de l'enveloppe et de gestion de la matrice neuronale (« Copie : », « Enveloppe de », filtres « Colons / Alliés / Hostiles ») (lot C2, 29/12).

## 11. Lettres, messages, quêtes et journal

- [ ] Achat d'un invité avec Hospitality et Storefront actifs : message « {colon} ({faction}) a acheté … pour … d'argent » (texte de Storefront, comme en anglais) ; sans Storefront : « Un membre de … a acheté … » (synchro des Keyed, 09/12).
- [ ] **Accord au genre dans la grammaire** (`RulePackDef`, `{RECIPIENT_gender ? … }`, confirmé par le code : `GrammarResolver.ResolveAllFunctions`, pas encore vu en jeu) : interactions de Romance on the Rim (« est resté·e un instant silencieux·se », « s'est endormi·e », « touché·e », « lui/elle aussi », formes « ·e »), éveil des Nés de la spirale (« rassuré·e »), interactions entre clones de Genderbending Corrupted Obelisk (`{INITIATOR_gender ? : e}`), journal de séduction d'Intimacy (« Émoustillé·e ») (toutes familles).
- [ ] Messages de mort accordés (« taillad… », électrocution) (officiel, 07/12).
- [ ] Medieval Trader Airships : lettre d'arrivée et nom du marchand (« La Chope rouillée, guilde ») ; DragonBond : noms des factions, colonies et codex vélonirs ; Van's Ogrok Xenotype : noms de famille (« Panse-de-Fer ») (Médiéval, 24/12).
- [ ] Quêtes Better Beggars : « mendiants poursuivis », lettres de mort et d'arrestation (Factions 27/11, contrôles 02-03/12).
- [ ] Quêtes Aoba : Ascension Megacorp, « raid d'avant-poste », prêt de colons (`slateRef` traduits à la main) ; lettres du groupe de boss (`DMS_Boss`, « Unité errante : [escortees0_label] ») ; traitement de documents (`[docType]`, `[docReason]`) (Aoba 27/11, textes 1.7 06/12).
- [ ] Orphanage and Daycare : longue description de la quête de garderie (`{lodgers0_gender ? un : une}`, `{asker_gender ? … }`) (Biotech, 27/11).
- [ ] Protocol Anomaly : rangs du syndicat (« exécuteur », « lieutenant des opérations »…), noms de quêtes réordonnés (« Signal de l'avant-poste », « Menace : les fanatiques »), lettres des quêtes d'invité (Anomaly, 28/11).
- [ ] Void Universe : dialogues de fin, fenêtre de la console (échanges contre du plastacier) ; notes d'étude de l'obélisque dénaturé (Better Distress Call, Void Universe) (Anomaly 28/11, void 08/12).
- [ ] Lettres d'arrivée de Wander Joins Plus et Rescuee Joins Plus (« Passions : ») ; Dignified Departure (« a trouvé la mort », « {1} a accueilli {0} ») ; Intimacy : lettres de ponte et d'éclosion (Colons, 27/11).
- [ ] Repair Hubs : lettre de mutation (`{1}` retiré, « son corps ») (Construction, 27/11) ; Letter Permanent Injury : ordre `{2} de {0} {1}` (Médecine, 29/11).
- [ ] Récompenses de rituel : lettres de New Ritual Reward et More Ritual Rewards (Idéologie, 28/11).
- [ ] Messages de Vehicle Framework qui nomment le véhicule (`{0_labelShort}`) (glossaire 07/12, textes périmés 08/12).
- [ ] Odyssey : Holo-IA (sigles développés laissés en anglais, voix de chaque persona) ; formes « {0} » sans accord (« est en vol », « fait l'objet d'un remplacement automatique ») ; anglais fautif repris tel quel (label identique pour VGE_ShatteredAsteroid et VGE_GiantAsteroid, descriptions copiées de VGE_MechanoidInformationSpire, « board the gravjumper » traduit « aborder le vaisseau ennemi ») (Odyssey, 29/11).
- [ ] Comps du rituel de lancement de vaisseau (GravTech, Compact Workbenches, VGE) (contrôles du 02-03/12).
- [ ] Psycasts : 90 invocations de mechs de Mechanitor Sentinel (« Pirate une lointaine usine mécanoïde… ») (Psycasts, 28/11).
- [ ] Messages de mort « {PAWN_gender ? … } » de Roo (lot A, 27/12).
- [ ] Control Spine : quête de l'installation occupée (titre « Chasser le Chœur de la Nuit de … », description, site) ; Cinders : appels de détresse radio et nom suivi de « (… jours restants) » (29/12).
- [ ] Buzzers et Keshig : salutations de faction par la console (lot B1, 28/12).
- [ ] Chimera Creation : rituel de création de chimère (description, avertissements, lettres de réussite et d'échec), lettres de trahison (majuscule en début de phrase, accords), alerte « Chimère affamée ».

## 12. Réglages des mods (Options > Réglages des mods)

- [ ] Textes longs : Sling Framework, VVE Raid (« RimThunder : reconstitution 39-45 ») (Véhicules) ; Psycasts² (paliers Éveillé / Éclairé / Illuminé / Transcendant, cartes d'éveil, fenêtres raccourcies) (Psycasts) ; Void Universe (28/11).
- [ ] Fortified : compagnies de DMS Ancient Corps (« Équipe antichar ») affichées telles quelles, majuscule gardée ; sinon les passer en minuscule et retirer `Fortified.CompanyDef` de `$capsTypes` dans `Audit-Dette.ps1` (majuscules, 08/12).
- [ ] RimSaves (fenêtre de sauvegarde : tri, aperçu, « Supprimer la sélection »), No Job Authors, Use Bedrolls, Raids For Me : réglages traduits ; « {0} sélectionnées {1} » de RimSaves, sens de {1} non vérifié (inclus le 09/12).
- [ ] Manipulator Beam Emitter : réglages (libellés longs « Charger capsules de transport et navettes ») (lot B2, 29/12).
- [ ] Complex Jobs et Advanced Bionics Expansion : menus XML Extensions ; LWM's Deep Storage : réglages, « ({0} max. par objet : {1} kg) » dans l'onglet Contenu (30/12).

## 13. Sans écran précis (à voir quand ça se présente)

- [ ] RimWorld of Magic Aetheric : titres et descriptions des grimoires et des manuels de combat, noms des rituels (don, rupture) et des rôles (chercheur du néant, chasseur de sorcières, maître d’exercice), réécrits pour le français ; journal des discours de don et de rupture, récits d’idéologie, inspirations, titres du codex (25/12/2026).
