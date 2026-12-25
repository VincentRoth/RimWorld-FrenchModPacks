# Constats : famille Haute technologie (état des lieux)

État : **clos**. Validé par l'utilisateur et corrigé le 25/12/2026 (165 entrées), les deux contrôles proposés sont dans `Audit-Dette.ps1`.

Exception : `DMS_Make_BattleFrame.label` (Dead Man's Switch) garde « produire un ami de bataille ». Le constat proposait de le changer, mais l'unité produite s'appelle « ami de bataille » (*Battle Friend*) dans le jeu et dans le glossaire (06/12/2026).

Méthode : `Status-Translations.ps1`, `Audit-Dette.ps1 -Only`, comparaison du même anglais traduit différemment, relecture des libellés courts (un sur quatre pour Shuttle Extension), sondage d'une cinquantaine de descriptions, historique git de `out\` pour les textes dont l'anglais a changé.

## 1. Avancement

10 mods, 9 008 entrées, 100 % traduites. Aucune entrée à `TODO` ou `ATTENTION`, aucun écart relevé par `Audit-Dette.ps1` (173 cas gardés).

| Mod | Entrées | Reports automatiques à relire | Constat |
|---|---|---|---|
| CeleTech Arsenal - Shuttle Extension | 4 040 | 456 | Reports hors contexte dans l'interface (§2) |
| CeleTech Arsenal MKIII | 1 942 | 284 | Quelques réglages et boutons en anglais (§4) |
| Fray of the Fog | 1 221 | 44 | 17 textes périmés (§3) |
| Sunset Technology 3 | 1 069 | 25 | Détails (§4) |
| Ushankas Hacking Expansion | 320 | 45 | Rien de notable |
| CeleTech Arsenal Expanded | 153 | 0 | Rien de notable |
| Integrated Bionic Organs | 128 | 0 | Rien de notable |
| Hacking Expansion: Research Overhaul | 68 | 14 | Rien de notable |
| CeleTech Faction | 56 | 0 | Rien de notable |
| CeleTech Subsonic Disruptor | 11 | 0 | Rien de notable |

## 2. Shuttle Extension : reports automatiques hors contexte

La mémoire de traduction a recopié des mots isolés venus d'autres mods. Le sens ou l'accord est faux :

| Anglais | Français actuel | Proposition | Entrées |
|---|---|---|---|
| Loaded | Fortunée | Chargé | 3 |
| Missing | Disparu | Manquant (« Absent » pour un membre d'équipage) | 9 |
| Dining (activité, panneau d'habitat) | Restaurant | À table / Repas | 2 |
| Clean / Dirty (réglages) | Propre / Sale | Non modifié / Modifié (sens confirmé par le chinois du mod) | 2 |
| Set {0} | Ensemble {0} | Régler à {0} | 1 |
| processing (emplacement) | traitement de | traitement | 1 |
| Priority: {0} | Prioritaire : {0} | Priorité : {0} | 1 |
| Ready | Prêts | Prêt | 6 |
| Locked | Verrouillés | Verrouillé | 3 |
| Completed | Accomplie | Terminé | 2 |
| Medicine | médecine | Médicaments | 3 |
| Doctor | Docteur | Médecin | 2 |
| disabled (bouclier, stock froid de la prison) | désactivée | désactivé | 2 |
| work (unité) | travailler | travail | 1 |
| W (repli d'icône d'arme) | O | A | 1 |
| Mechs / mech | Mechs / mech | Mécanoïdes / mécanoïde | 2 |

**Majuscule initiale manquante** : 47 libellés d'interface (Médical, Énergie, Lits, Armes, Animaux, Nourriture, Capacité, Établi…) sont en minuscule alors que l'anglais et la règle des textes Keyed demandent une majuscule. Tous viennent des reports automatiques. Un cas identique dans MKIII (Manage → gestion).

**Termes à unifier dans le mod** :

| Anglais | Formes actuelles | Proposition |
|---|---|---|
| auto-worktable | établi automatique / table de travail automatique (3) | établi automatique (validé) |
| weapon bay | segment d'armes / baie d'armes (4) | segment d'armes (« segment » validé) |
| cooldown | temps de recharge / délai de rechargement (1) | temps de recharge (validé) |
| feeder | colon nourricier / distributeur (1) | colon nourricier (validé) |
| shield down | bouclier tombé / bouclier à terre | bouclier hors service |
| leaving skyfaller (messages d'erreur, 7) | chute du ciel de départ | navette en partance |
| 6mm, 40mm | 6mm / 6 mm | 6mm, forme des armes CeleTech |

## 3. Fray of the Fog : textes français restés sur l'ancien anglais

La réextraction du 09/12/2026 a mis à jour l'anglais, mais la traduction n'a pas suivi et la marque `ATTENTION` n'y est plus. Aucun de nos contrôles ne voit donc ce défaut.

| Clé | Écart |
|---|---|
| `dvd_StaffFray` (nom, tir, description) | fractal staff, encore « bâton ichoreux » ; description entière à refaire |
| `dvd_Projectile_Psyblade` | spireglass nail, encore « psylame » |
| `dvd_Silentium.description` | description à refaire |
| `dvd_Bionic{Arm,Eye,Heart,Leg,Liver,Lung}Fray_Upgraded.description` (affections) | 6 descriptions : l'anglais décrit désormais le noyau de pseudo-chair et la fin des effets secondaires |
| `dvd_InfusionDrawback.description` | cause de l'affection reformulée |
| `dvd_PolytoolFray.description` | comparaison avec les mains multiformes des dualis ajoutée |
| `dvd_IncidentBlackMoonFragment.letterText` | les mécanoïdes défendent le fragment « une fois réveillés » |
| `dvd_IncidentSalvageFray.letterText`, `dvd_StabilizerFray.description`, `dvd_HearingSensorFray.label` | à relire, écart mineur |

Écarts au glossaire dans le même mod :

| Anglais | Français actuel | Proposition |
|---|---|---|
| fractal staff | bâton ichoreux | bâton fractal |
| spireglass nail | psylame | pointe de verre-flèche |
| murkwire (3) | fil d'éternombre | filombre (validé) |
| vesselkind skip | saut de vaisseau | saut de réceptacle (validé pour vesselkind) |
| gestate augurer absentia (2) | gester | produire, comme les autres recettes |

## 4. MKIII et Sunset Technology 3

| Mod | Anglais | Français actuel | Proposition |
|---|---|---|---|
| MKIII | Uninstall (2) | Uninstall | Désinstaller |
| MKIII | [The game needs to be restarted] (2) | gardé en anglais | [redémarrage du jeu nécessaire], comme Sunset |
| MKIII | Weapon cooldown piercing multiplier | …du temps de recharge des armes perforantes | Multiplicateur du temps de recharge des armes |
| MKIII | Sniper (mode de tir) | Sniper | Précision |
| MKIII | Pulse (projectile) | Pulse | impulsion |
| MKIII | EMP dans les phrases et libellés (17) | EMP | IEM (officiel) ; EMP gardé dans les noms de munitions APDS-EMP |
| MKIII | neural boost / booster / neural booster | boost neural / booster neuronal / amplificateur neural | amplification neuronale / amplificateur neuronal |
| Sunset | Drill bit durability | Usure du foret | Durabilité du foret, comme « Durabilité du canon » |
| Sunset | Overload cooldown | récupération de surcharge | recharge après surcharge |

`CommandToggleTurret` (Toggle Fire Mode → « Activer tourelle ») reste tel quel : c’est une clé du jeu de base, notre texte garde l’officiel pour toutes les tourelles.

## 5. Même défaut hors de la famille

La même recherche sur tout `out\` donne 423 entrées dont l'anglais a changé sans que le français bouge. 250 sont des descriptions de Flooring Floors où « wood » a seulement disparu, et presque toutes les autres sont des corrections de fautes ou des reformulations sans effet sur le français. Hors de Fray, 7 entrées sont à reprendre :

| Mod | Clé | Écart |
|---|---|---|
| Mech Resonance | `MR_NetworkSeizure.description` | portée de 100 cases et rayon de 10 cases ajoutés |
| Mech Resonance | `MR_DeepIntegration` (description, version courte) | autoréparation des mécanoïdes ajoutée |
| Mech Resonance | `MR_NetworkAccess` (description, version courte) | fonctionnement reformulé |
| Dead Man's Switch | `DMS_Make_BattleFrame.label` | « ami de bataille » : l'anglais a corrigé *Friend* en *Frame* |
| DMS Mobile Dragoon | `DMS_Apparel_JumpThruster.description` | propulseur devenu lourd, encore « petit » |

Limite : la recherche ne remonte qu'au 28/11/2026, début de l'historique de `out\`.

## 6. Prévention proposée

Ajouter à `Audit-Dette.ps1` deux règles : libellé Keyed en minuscule quand l'anglais commence par une majuscule, et texte dont l'anglais a changé depuis la dernière modification du français.

## 7. Restes connus

- Contrôle en jeu de la famille : `Verifications_en_jeu.md` (console, onglet Architecte, jauges des tourelles).
- Candidats à ajouter à la famille : Sparkling Worlds - Full Mod, Ushankas Glittertech Expansion, Ushankas Biological Warfare (`Dette.md`).
