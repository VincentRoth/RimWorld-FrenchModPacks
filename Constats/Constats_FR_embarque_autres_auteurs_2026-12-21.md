# Relecture du français embarqué : mods d'autres auteurs que Mlie (21/12/2026)

Demande de l'utilisateur : relire la qualité du français des autres mods de la collection « Mods au français intégré » (3853457832), et chercher pour chacun une traduction tierce ou un dépôt de code (en vue d'une PR).

- **Périmètre** : 48 mods d'autres auteurs que Mlie. MedPod (PR acceptée le 21/12) et Ambient Light (relu le 19/12) étaient déjà faits ; il en reste **46**.
- **Méthode** :
  - mesure `Inventaire\Test-FrEmbarque.ps1 -Force`, sortie `Inventaire\work\fr_embarque\2026-12-21_autres` ;
  - lecture **intégrale** des 21 mods de 60 textes ou moins ;
  - pour les 25 autres : 35 textes courts et 8 longs tirés au hasard, plus les indicateurs automatiques (`synthese.csv`, `entrees_signalees.csv`) ;
  - termes comparés à `Officiel.csv`.
- **Dépôts** : lien du champ `url` de `About.xml` ou de la description Workshop, vérifié sur GitHub ; tous les dépôts trouvés existent, sont actifs (dernier envoi en 2026) et contiennent `Languages/French`.
- **Traductions tierces** : `Traductions_tierces_cibles.csv` et `Traductions_fr_connues.csv`, avec les dates du Workshop.
- Rien n'a été corrigé ni modifié dans le registre : constats seulement, à décider avec l'utilisateur.

## Points saillants

1. **RimToll** (`forti.rimtoll`) **n'embarque plus de français** : la version 2.0.1 n'a que `Languages\English`. Le registre le note encore « bonne, 99 % » (constat du 09/12). Il n'a plus sa place dans la collection ; il est hors inventaire, donc à traduire par le pack s'il y entre (décision de l'utilisateur : famille).
2. **Dynamic Trade Interface** est tombé à **70 %** (73/103 ; registre : 97 %, « exclu (≥ 95 %) ») : les 29 `TradeColumnDef` (noms et descriptions des colonnes du tableau de commerce) ne sont pas traduits. Sous le seuil, il devrait revenir dans le pack (famille Factions selon le registre).
3. Trois mods restent sous 95 % : Unique Melee Weapons (**87 %**), RimMarket (**89 %**), Map Preview (**88 %**). Les deux premiers sont dans `Exclusions.csv` ; Map Preview est hors inventaire.
4. **Traductions tierces** : celles qui existent sont toutes **plus anciennes** que le mod, et le français embarqué est plus à jour :

   | Traduction tierce | Mise à jour du [Fr] | Mise à jour du mod |
   |---|---|---|
   | Map Preview [Fr] (Joedox) | 08/2025 | 11/2026 |
   | Stack XXL [Fr] | 07/2024 | 10/2026 |
   | Dubs Mint Minimap [Fr] | 07/2025 | 10/2026 |
   | Zombieland [Fr] | 06/2026 | 12/2026 |
   | RimMarket - Traduction française (skyroxfr) | 10/2026 | 12/2026 |

   - Achtung! [Fr] (2785935228) n'est plus sur le Workshop.
   - Les megapacks de Qux et de Bobi couvrent aussi Almost There Fork, Dynamic Trade Interface, Stack gap, Camera+, RimMarket et Map Preview.
   - Aucune ne justifie de remplacer le français embarqué.
5. **Dépôts** : 26 des 46 mods ont un dépôt GitHub qui contient le français (colonne « Dépôt » ci-dessous). Les 20 autres n'ont pas de code publié connu ; pour eux, une correction ne peut passer que par un commentaire sur le Workshop ou par le pack.

## Synthèse

Verdicts proposés : **bonne** (rien ou détails), **bonne, détails** (défauts mineurs corrigeables par une petite PR), **passable** (contresens, termes officiels faux à plusieurs endroits, ou forme négligée), **incomplète** (moins de 95 %).

| Mod | Textes | Couverture | Registre | Proposé | Dépôt | Points principaux |
|---|---|---|---|---|---|---|
| RimToll | 0 | **0 %** | bonne | **sans français** | — | `Languages\French` retiré en 2.0.1 |
| Dynamic Trade Interface | 103 | **70 %** | bonne | **incomplète** | Zeracronius/DynamicTradeInterface | 29 `TradeColumnDef` non traduits ; le reste est bon |
| Unique Melee Weapons | 434 | **87 %** | bonne | **incomplète** | sam-hunt/UniqueMeleeWeapons | `namerLabels` non traduits (ils entrent dans le nom des armes uniques générées), libellés de soins ; le texte traduit est très bon |
| RimMarket | 1011 | **89 %** | bonne | **incomplète** | — | 104 textes non traduits (nouveautés, enchères, actualités) ; « {0} argent » au lieu de « {0} d'argent » |
| Map Preview | 86 | **88 %** | bonne | **incomplète** | m00nl1ght-dev/MapPreview | 9 textes du publieur de journaux HugsLib non traduits ; une info-bulle (`platformInfo_tip`) traduit un ancien texte |
| Camera+ | 298 | 98 % | bonne | **passable** | pardeike/CameraPlus | termes officiels faux : « Méchanoïde » (officiel : mécanoïde), « mécaniteur » (méchanitor), « Crise de nerfs » (crise mentale), « traînard » (zombie, *shambler*), « Repos mortuaire » (repos de la mort) ; « Pas de vêtements » pour *Not apparel* ; « pions » |
| Simple Improve | 47 | 100 % | bonne | **passable** | Zei33/rimworld-simple-improve | gérondif « améliore », « améliorant », « Améliorateur » ; niveaux mal rendus (*Novice* → « Compagnon », *Master* → « Chevronné », *Artisan* → « Perfectionniste ») ; majuscules à l'anglaise ; `%` sans espace |
| Directly Abandon Settlement | 15 | 100 % | bonne | **passable** | — | *tile* rendu tantôt « tuile », tantôt « colonie » ; « période de recharge » / « délai » / « temps restant » pour le même réglage ; espaces en tête d'un libellé |
| Almost There! Fork | 21 | 100 % | bonne | **passable** | duztamva/Almost-There-Fork-1.5- | anciens textes négligés : « Presque arrivé (Heures): », « voyager la nuit », « ne reposera plus la nuit », guillemets droits, pas d'espace avant `!` ; les textes récents sont bons |
| Readable Numbers | 34 | 100 % | bonne | **passable** | 7h0m4s/RimworldReadableNumbers | majuscules à l'anglaise (« Nombres Lisibles », « Paramètres Généraux ») ; « Décimal » employé comme nom (séparateur décimal) |
| Disease Immunity Progress Tracker | 141 | 100 % | bonne | bonne, détails | Lornath/RimworldDiseaseImmunityProgressTracker | « infarctus » (officiel : attaque cardiaque) ; majuscules (« Accumulation Toxique », titre du mod) ; `%` sans espace |
| Birth Quality Lifespan Fix | 6 | 100 % | bonne | bonne, détails | SaltGin/BirthQualityLifespanFix | noms de gènes non officiels : « Sans-âge » (jeunesse éternelle), « Instabilité Cellulaire Mineure » (légère instabilité cellulaire) ; « Lorsqu'activé » |
| Achtung! | 124 | 100 % | bonne | bonne, détails | pardeike/Achtung2 | « risque de démence » pour *mental-break risk* (**erreur de ce constat, 23/12/2026** : c'est le terme officiel de l'alerte, `BreakRiskMajor` « Risque de démence majeure » ; rien à corriger) ; le reste est excellent |
| Biosculpter Detox | 18 | 100 % | bonne | bonne, détails | Zei33/rimworld-biosculpter-detox | « manque » pour *withdrawal* (officiel : sevrage) : gardé, plus clair ici (décision de l'utilisateur du 23/12/2026) |
| Butter++ | 116 | 100 % | bonne | bonne, détails | — | *mechanites* rendu « mécanoïdes » (contresens) ; « prefix(es) » non traduit dans un message de journal |
| HostageTaker | 151 | 97 % | bonne | bonne, détails | — | « Bonne volonté » pour *Goodwill* (officiel : relations) ; accords « (e) » |
| Prisoners Can Betray | 360 | 97 % | bonne | bonne, détails | — | « creepjoiners » non traduit ; « Compétence Sociale » ; 7 textes non traduits (hediff traître) |
| Crypto-Tech : Craftable (Joedox) | 192 | 100 % | bonne | bonne, détails | — | quelques fautes : « une crypto-bouclier lourd », « que maniés », points finaux manquants ; « se crachant sur une planète » (calque) |
| Stack gap | 27 | 100 % | bonne | bonne, détails | — | « Piles identiques » et « Piles similaires » pour le même réglage ; l'info-bulle cite un libellé qui n'existe pas |
| Pawn Target Fix | 15 | 100 % | bonne | bonne, détails | — | `%` sans espace ; « ticks » |
| Cargo Fuel & Reserve | 14 | 100 % | bonne | bonne, détails | — | une phrase omise (« Apply saves… ») ; deux-points manquant |
| Go the Fork to Sleep | 3 | 100 % | bonne | bonne, détails | Maxhd1234/CM_Go_To_Sleep | « Pas assez fatigué » avec majuscule alors qu'il suit « Impossible de dormir » |
| Chemfuel Appliances Expanded | 78 | 97 % | bonne | bonne, détails | — | pensée « ate deep fried food » non traduite (2 textes) |
| Xenogerm Trader Stock | 77 | 100 % | bonne | bonne, détails | sam-hunt/XenogermTraderStock | « commerçant » pour *trader* (officiel : marchand) |
| Persona Weapons Unbound | 211 | 100 % | bonne | bonne, détails | sam-hunt/PersonaWeaponsUnbound | guillemets droits autour des noms (`"{0}"`) |
| Hospitality - Invite to Stay | 48 | 97 % | bonne | bonne, détails | — | « Pion » (officiel : colon) ; « Au sol » (à terre) ; un `reportString` non traduit |
| Zombieland | 721 | 95 % | bonne | bonne | pardeike/Zombieland | manques : formes implicites et libellés techniques (Mote) ; « dangers anciens » (officiel : danger antique) |
| New Game Plus | 352 | 100 % | bonne | bonne | boundir/NewGamePlus | « pions » ; « Affichage des Zones » |
| Dubs Mint Minimap | 60 | 96 % | bonne | bonne | Dubwise56/Dubs-Mint-Minimap | manques : 2 libellés Mote (invisibles) |
| YART | 109 | 100 % | bonne | bonne | csh1668/YetAnotherResearchTree | rien |
| Local Mineral Scanner | 39 | 100 % | bonne | bonne | sam-hunt/LocalMineralScanner | `%` sans espace |
| Unique Weapons Unbound | 243 | 100 % | bonne | bonne | sam-hunt/UniqueWeaponsUnbound | rien |
| Overlord, Hemophage, Toxin, Shipcracker Warcasket | 64 à 149 | 98 à 100 % | bonne | bonne | sam-hunt/… (4 dépôts) | très bon, termes officiels respectés ; 1 ou 2 formes implicites manquantes |
| Empire Progressive Buildings | 286 | 100 % | bonne | bonne | — | rien |
| RimPacts - Diplomacy Overhaul | 24 994 | 99 % | bonne | bonne | — | traduction soignée ; termes officiels (« relations ») |
| Realistic Rain | 27 | 100 % | bonne | bonne | — | rien |
| Adaptive Storage Neolithic Renew | 29 | 100 % | bonne | bonne | vbardales/Rimworld-Adaptive-Storage-Neolithic-Renew | rien |
| Stack XXL | 33 | 100 % | bonne | bonne | IndeedPlusPlus/RimworldStackXXL | rien |
| Chrono Save | 21 | 100 % | bonne | bonne | Zei33/rimworld-chrono-save | rien (« Mode Engagement » officiel) |
| Pick Up And Haul - Shared Storage Access | 11 | 100 % | bonne | bonne | — | « pion » une fois |
| Most Skilled Bill, Continue Button, Cherokee Sling | 1 à 4 | 100 % | bonne | bonne | phoenix : poolphoenix/ContinueButton-workshop | rien |

## Pistes, à décider avec l'utilisateur

- **PR possibles** (dépôt connu) :
  - *passable* : Camera+, Simple Improve, Almost There Fork, Readable Numbers ;
  - *incomplète* : Dynamic Trade Interface, Unique Melee Weapons, Map Preview ;
  - *détails* : Achtung!, Disease Immunity Progress Tracker, Birth Quality Lifespan Fix, Biosculpter Detox, Xenogerm Trader Stock, Persona Weapons Unbound, Go the Fork to Sleep.
  - Les mods de Sam Hunt (8 dépôts) et de Zei33 (3) sont tenus par des auteurs actifs.
- **Sans dépôt** : Directly Abandon Settlement (*passable*) et RimMarket (*incomplète*) ne peuvent être corrigés que par le pack (les mettre dans `Inclusions.csv` ou les sortir d'`Exclusions.csv`) ou par un message à l'auteur.
- **Registre** :
  - RimToll : passer en « sans français » et le retirer de la collection ;
  - Dynamic Trade Interface : couverture 70 %, à faire revenir dans le pack ;
  - mettre à jour les couvertures et la date de relecture des autres mods (non fait).

## Suite donnée (22/12/2026)

- **PR préparées pour les 14 mods à dépôt** (décision de l'utilisateur du 21/12, « Oui, toutes ») : clones dans `PR\<dossier>`, descriptions dans `PR\_PR_descriptions\`, suivi dans `PR\Suivi_PR.csv` et `PR\README.md` (« Lot du 22/12/2026 »). Rien n'est envoyé : la soumission reste à faire par l'utilisateur.
- **Corrections de ce constat** :
  - *Unique Melee Weapons* n'est pas incomplet : les `namerLabels`, libellés de soins et stades sont traduits sous des clés indexées (`comps.5.namerLabels.0`, `stages.0.label`), que `Test-FrEmbarque` ne rapproche pas des clés à handle de l'extracteur. Sa couverture réelle est proche de 100 %. Sa PR ne porte que sur la typographie.
  - *Dynamic Trade Interface* : la cause des 70 % est trouvée. Le fichier DefInjected français est posé à la racine de `DefInjected\`, sans dossier de type, et le jeu ne le charge pas. La PR le déplace. Tant qu'elle n'est pas acceptée, les colonnes restent en anglais en jeu (point « registre » ci-dessus inchangé).
  - *Simple Improve* : `gerund` « améliore » et `reportString` « améliore TargetA. » sont **conformes** à l'officiel (« répare », « répare TargetA. ») ; seuls `labelShort` et `gerundLabel` étaient à corriger.
  - *Camera+* : « pion » remplacé par « personnage », ou « créature » pour les couleurs d'animaux (décision de l'utilisateur du 22/12, « pion » n'a pas de sens en français ici ; ajouté au glossaire, ligne *pawn*).
  - *Persona Weapons Unbound* : le dépôt (16/12) est plus récent que la publication (12/12) ; la PR se limite à la typographie sur son texte actuel.
- **Limites de `Test-FrEmbarque` relevées** (corrigées le 22/12 : `Dette_historique.md` §2 ; UMW remesuré à 97 %) : clés indexées non reconnues (fausse couverture basse) ; listes `rulesStrings` du `fill` tronquées au nombre d'éléments anglais (19 règles accordées au genre ramenées à 12 pour UMW). Le `fill` ne doit donc pas servir à écraser une liste sans vérification.
- **Registre mis à jour le 22/12** (demande de l'utilisateur) :
  - *RimToll* : 0 % (0/322), inactif, `hors inventaire (FR embarqué 0 %, à traduire si ajouté au pack)` ; sorti de la collection « Mods au français intégré » (`collection_FrEmbarque.js`, 102 mods). Son entrée au pack reste une décision de l'utilisateur (famille).
  - *Dynamic Trade Interface* : 70 % (73/103), ajouté à `Inclusions.csv` (à retirer quand la PR sera acceptée et publiée), registre `inclus (Inclusions.csv)`, PR « préparée 22/12/2026 ». Inventaire et `Families.json` régénérés : il revient dans la famille Factions, synchronisé (`-Only`), dans `collection_Factions.js` et hors de `collection_FrEmbarque.js`. Sa traduction dans `out\` est complète (0 TODO).
  - Couvertures des 6 mods remesurés avec les clés indexées : voir `Dette_historique.md` §2.
- Restent ouverts : mods sans dépôt (Directly Abandon Settlement, RimMarket) ; soumission des 14 PR.
