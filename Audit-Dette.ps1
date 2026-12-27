<#
.SYNOPSIS
    Relevé de la dette de traduction : écarts aux règles de Conventions.md dans les textes déjà traduits.

.DESCRIPTION
    Lit TranslationExtractTool\out\<packageId>\Languages\French (lecture seule) et Families.json, et relève
    sur les entrées traduites (hors TODO et commentaires) :
      - Encodage (08/12/2026) : texte mal décodé (UTF-8 lu en Windows-1252 : « Ã© », « Ã  », « â€™ »,
        « Â« », « Å“ ») ou octets invalides (U+FFFD), dans les XML et les fichiers de mots (Strings\*.txt) ;
      - Syntaxe : raccourcis non développés (§, }P{), {X_gender ? ...} sans « : », accolades ou crochets
        non appariés, « S'[X_pronoun] » (donnerait « S'elle »), « [X_objective] a » (donnerait « la a »),
        TODO laissé dans un texte ; féminin mal assemblé (25/12/2026) : « qu'il{X_gender ? : le} » donne « qu'ille » ;
      - Termes : vie-morte, stellique, cataphractaire, pion, méca (sauf mods où le glossaire le valide), mechanitor ou mécanitor (officiel : méchanitor), « mécha » hors famille Aoba,
        message des navettes au masculin, tiret long ;
      - Majuscules des libellés (label en majuscule, hors types affichés tels quels, Conventions §2) ;
      - Descriptions de recherche à l'infinitif, jobString au nom (« Fabrication de… ») ;
      - Descriptions de recherche commençant par « Permet de » (26/12/2026 ; officiel : « Vous permet de ») ;
      - Terme face à l'anglais (26/12/2026) : tournure écartée quand l'anglais a le terme (table $pairRules : sun lamp,
        ideo, mental break, darklight, point defense…), au pluriel et au féminin aussi, textes longs et Keyed compris ;
      - Article des opérations (08/12/2026) : recette « installer / retirer » à l'article défini
        (officiel : « Installe un bras bionique. », « Retire une glande d'armure. ») ;
      - Accord au genre du colon : participe après un symbole de colon, sans {X_gender ? ...} ;
      - Formes des PawnKind : pluriel identique au singulier, féminin identique au masculin, singulier écrit au
        pluriel, forme de stade (lifeStages) qui masque le mâle ou la femelle de l'espèce ;
      - Scénarios (07/12/2026) : nom (label, scenario.name) en minuscule ; scenario.name différent de label au même anglais ;
      - Termes lus dans l'anglais (commentaire « EN: ») : « void » traduit « vide » (officiel Anomaly : néant ;
        le vide spatial reste « vide » : anglais qui parle de l'espace et symboles de gènes ignorés) ; « ancient » traduit « antique » (« ancien » ; Antiquité,
        religions et « Danger antique » officiel exceptés) ;
      - Majuscule après deux-points (25/12/2026) : règle de texte généré (rulesStrings) avec « : » suivi d'une
        minuscule ; le jeu y met une majuscule (Conventions §7). Titres, noms et libellés de lettres ignorés ;
        idem pour « ... » suivi d'une espace ordinaire (écrire une espace insécable) ;
      - Barre oblique en double devant n, glitterworld, rimworld et ideoligion mal rendus (25/12/2026) ;
      - Glossaire (07/12/2026) : terme de plusieurs mots du Glossaire.csv (validé ou officiel) présent dans
        l'anglais, dont le terme français manque dans la traduction. Chaque ligne ne vaut que pour les mods
        de sa colonne « mods » (Core, DLC ou vide : partout) ; les noms introuvables sont listés à la fin.
        Lignes globales : colonne portee = « générique » (noms forgés de matériaux et ressources, un mot admis)
        ou français égal à la colonne officiel ; il suffit alors d'un de leurs mots ;
      - Glossaire, terme écarté : terme refusé dans une remarque (« pas « … » », « « … » écarté »), quand
        l'anglais contient le terme de la ligne (sauf mods où une autre ligne valide ce mot : « mécha » Aoba) ;
      - Majuscules de l'interface (25/12/2026) : texte Keyed court en minuscule alors que l'anglais commence par une majuscule ;
      - Anglais modifié (25/12/2026) : l'anglais a changé depuis que le français a été écrit (historique git de out et
        fichiers actuels), sans marque ATTENTION. Clé relevée : « cle #empreinte de l'anglais », donc un cas gardé
        revient si l'anglais change encore. Toujours contrôlé avec -Only ; relevé complet : -AnglaisModifie (plus long) ;
      - Officiel : même anglais court, même type et même champ qu'un texte officiel unique, traduit autrement ;
      - Cohérence entre mods : même libellé anglais court (label, verb…, sans texte officiel) traduit
        autrement que dans la majorité des mods ; « sans majorité » : variantes à égalité.
    Les cas déjà relus et gardés volontairement sont dans Dette_gardes.csv (point, decision, packageId,
    type, cle, valeur) et ne sont pas remontés (sauf -IncludeKept). Une détection est une piste, pas une
    erreur sûre : relire chaque cas avant de corriger (Dette.md, Methode.md).
    N'écrit que le CSV du relevé (et Dette_gardes.csv avec -AddToKept).

.PARAMETER OutRoot
    Dossier out de l'extracteur (par défaut ..\TranslationExtractTool\out).

.PARAMETER Only
    packageId ou familles à relever (liste, préfixe FrenchPack_ facultatif), ex. -Only 'lts.i,Aoba'.

.PARAMETER Csv
    Fichier du relevé (par défaut Inventaire\work\Dette_releve.csv).

.PARAMETER IncludeKept
    Remonte aussi les cas listés dans Dette_gardes.csv (colonne garde = oui).

.PARAMETER AddToKept
    Ajoute les cas relevés à Dette_gardes.csv avec la décision -KeptReason. À n'utiliser qu'après avoir
    relu tous les cas du relevé et corrigé les vrais écarts.

.PARAMETER HorsPack
    Relève aussi les mods de out absents de Families.json (mods rendus à leur auteur par PR, exclus, réservés).
    Sans lui, un relevé complet ne lit que les mods du pack ; un mod nommé dans -Only est toujours lu.

.PARAMETER AnglaisModifie
    Contrôle aussi « Anglais modifié » dans un relevé complet (lit tout l'historique git de out).

.EXAMPLE
    .\Audit-Dette.ps1
    .\Audit-Dette.ps1 -Only 'telardo.romanceontherim,Aoba'
#>
[CmdletBinding()]
param(
    [string]$OutRoot,
    [string[]]$Only,
    [string]$Csv,
    [switch]$IncludeKept,
    [switch]$AddToKept,
    [string]$KeptReason = 'gardé après relecture',
    [switch]$PruneKept,
    [switch]$HorsPack,
    [switch]$AnglaisModifie
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $OutRoot) { $OutRoot = Join-Path (Split-Path $root -Parent) 'TranslationExtractTool\out' }
if (-not $Csv) { $Csv = Join-Path $root 'Inventaire\work\Dette_releve.csv' }
$keptFile = Join-Path $root 'Dette_gardes.csv'

# ---------- families: packageId -> family folder
$families = Get-Content (Join-Path $root 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$familyOf = @{}
foreach ($f in $families) { foreach ($m in $f.mods) { $familyOf[$m.packageId.ToLowerInvariant()] = $f.folder } }

$onlyList = @($Only | ForEach-Object { $_ -split '[,;]' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
$onlyMods = @{}; $onlyFams = @{}
foreach ($o in $onlyList) {
    $fo = if ($o -like 'FrenchPack_*') { $o } else { "FrenchPack_$o" }
    if ($families | Where-Object { $_.folder -eq $fo }) { $onlyFams[$fo] = 1 } else { $onlyMods[$o.ToLowerInvariant()] = 1 }
}

# ---------- kept cases
$kept = @{}; $keptRows = @()
if (Test-Path $keptFile) {
    $keptRows = @(Import-Csv $keptFile -Delimiter ';' -Encoding UTF8)
    foreach ($r in $keptRows) { $kept["$($r.point)|$($r.packageId.ToLowerInvariant())|$($r.cle)"] = $r.decision }
}

# ---------- rules
# Types whose label is shown as is (capital letter wanted), Conventions §2 « Interfaces des mods ».
$capsTypes = @{}
foreach ($t in @('WorkTypeDef','StatCategoryDef','ConceptDef','ScenarioDef','StorytellerDef','FactionDef','DifficultyDef',
        'TipSetDef','BackstoryDef','Vehicles.UpgradeTreeDef','Vehicles.VehicleTurretDef','Vehicles.IndicatorDef',
        'Exosuit.SlotDef','WalkerGear.SlotDef','Fortified.FFF_CamoDef','Fortified.CompanyDef','XmlExtensions.SettingsMenuDef',
        'ModSettingsFramework.ModOptionCategoryDef','USAC.USACProductDef','VBE.BackgroundImageDef',
        'Sandy_Detailed_RPG_Inventory.ItemSlotDef','PawnTableDef','AchievementsExpanded.AchievementDef',
        'AchievementsExpanded.AchievementTabDef','AlphaPrefabs.PrefabCategoryDef','VSEWW.ModifierDef',
        'SmashTools.Animations.AnimationParameterDef')) { $capsTypes[$t] = 1 }
$pawnSym = '[\[{](?:PAWN|SUBJECT|INITIATOR|RECIPIENT|ANYPAWN|OTHERPAWN|ASKER|ANIMAL|initiator|recipient)_'
$participle = '\b(?:est|était|a été|sera|reste|semble|devient|se sent|paraît|suis|me sens|ai été|s''est) (?:\S+(?:é|i|u|eux|if|ain|ier))[\s.,!]'
$termRules = @(
    @{ n = 'vie-morte (Glossaire : résurrection)'; r = '(?i)vie-morte|mort-vie' },
    @{ n = 'stellique / cataphractaire (officiel : stellaire, cataphracte)'; r = '(?i)stellique|cataphractaire' },
    @{ n = 'pion (officiel : colon)'; r = '(?i)\bpions?\b' },
    @{ n = 'méca (mécanoïde, ou mécha dans Aoba)'; r = '(?i)\b(?:bio)?mécas?\b' },
    @{ n = 'mechanitor laissé en anglais ou mécanitor (officiel : méchanitor)'; r = '(?<![A-Za-z_é])mechanitors?(?![A-Za-z_])|(?i)mécanitor' },
    @{ n = 'griffe motorisée (officiel : griffe énergétique)'; r = '(?i)griffes? motoris' },
    @{ n = 'chaleur neurale (officiel : échauffement neuronal)'; r = '(?i)chaleur neurale' },
    @{ n = 'psylien (officiel : lien psychique)'; r = '(?i)psylien' },
    @{ n = 'acidificateur de mort (officiel : dispositif dissolvant post-mortem)'; r = '(?i)acidificateur de mort' },
    @{ n = 'carburant chimique (officiel : chemfuel)'; r = '(?i)carburant chimique' },
    @{ n = 'cryptosommeil (officiel : hypersommeil)'; r = '(?i)cryptosommeil' },
    @{ n = 'antivide (officiel : anti-vide)'; r = '(?i)antivide' },
    @{ n = 'luciférium (officiel : luciferium)'; r = '(?i)luciférium' },
    @{ n = 'cellule d''énergie vanométrique (officiel : pile vanométrique)'; r = '(?i)cellules? d''énergie vanom' },
    @{ n = 'élision manquée de « de »'; r = '(?i)de (?:assez|artefact|échauffement)' },
    @{ n = 'psycaster gardé en anglais (psylanceur)'; r = '(?i)(?<!\[)\bpsycaste(?:r?s?)\b(?!\]|-(?:&gt;|>))' },
    @{ n = 'psyconcentration (officiel : concentration psychique)'; r = '(?i)psyconcentration' },
    @{ n = 'tiret long'; r = '—' }
)

# Terms checked against the English (26/12/2026, sampling of the last seven families): en = English term, r = French
# wording rejected when the English has it (plural and feminine included, unlike the glossary remarks), not = English
# that makes the wording right, skip = def types left out. Applies to texts of any length, Keyed included.
$pairRules = @(
    @{ n = 'searchlight : projecteur de surveillance'; en = '\bsearch ?lights?\b'; r = 'projecteurs? de recherche' },
    @{ n = 'neural interface : interface neuronale'; en = '\bneural interfaces?\b'; r = 'interfaces? neurales?' },
    @{ n = '(incoming) : (en approche)'; en = '\(incoming\)'; r = '\((?:arrivée|entrante?)\)' },
    @{ n = 'sun lamp : lampe horticole'; en = '\bsun ?lamps?\b'; r = 'lampes? solaires?' },
    @{ n = 'the Rim : « la Bordure » (féminin)'; en = '\brims?\b'; r = '(?-i:\b(?:le|du|au) Rim\b)' },
    @{ n = 'rimworld : monde périphérique (« la Bordure » pour the Rim)'; en = '\brim ?worlds?\b'; r = 'mondes? de la Bordure' },
    @{ n = 'world tile : case du monde'; en = '\bworld (?:map )?tiles?\b|\btiles? away\b'; r = '\btuiles?\b' },
    @{ n = 'landmark : point de repère'; en = '\blandmarks?\b'; r = '\bsites?\b'; not = '\bsites?\b' },
    @{ n = 'quadrum : saison'; en = '\bquadrums?\b'; r = '\b(?:quadrums?|quadrimestres?|trimestres?|cadrans?)\b' },
    @{ n = 'cooldown : temps de recharge'; en = '\bcooldowns?\b'; r = 'temps de récupération|délais? (?:de récupération|d''attente)' },
    @{ n = 'ideo : idéoligion'; en = '\bideos?\b'; r = '\bidéologies?\b'; not = '\bideolog(?:y|ies)\b' },
    @{ n = 'psycaster : psylanceur'; en = '\bpsycasters?\b'; r = '\bpsycho-?sensibles?\b|\bunités? psychiques?\b|\bpsychistes?\b|\bpsychomancien' },
    @{ n = 'machining table : établi d''assemblage'; en = '\bmachining (?:table|bench)'; r = '(?:établis?|tables?) (?:d''usinage|de mécanique)' },
    @{ n = 'tailor bench : établi de tissage'; en = '\btailor(?:ing)? (?:bench|table)'; r = '(?:établis?|tables?) de (?:couture|tailleur\b(?! de pierre))' },
    @{ n = 'recreation need : besoin de loisirs'; en = '\b(?:recreation|joy)\b'; r = 'besoins? de (?:plaisir|divertissement|joie)\b' },
    @{ n = 'toxic fallout : pluie toxique (l''événement du jeu)'; en = '\btoxic fallouts?\b'; r = 'retombées? toxiques?' },
    @{ n = 'gear tab : onglet Matériel'; en = '\bgear tab\b'; r = 'onglet\W{0,4}équipement' },
    @{ n = 'storyteller : narrateur'; en = '\bstorytellers?\b'; r = '\bconteu(?:r|se)s?\b'; skip = 'BackstoryDef' },
    @{ n = 'dark archotechnology : archotechnologie sombre'; en = '\bdark archotech'; r = 'archotech(?:nologie)?s? (?:noir|obscur|ténébreu)' },
    @{ n = 'goodwill : relations'; en = '\bgoodwill\b'; r = 'bonne volonté|bienveillance'; not = '\b(?:sign|gesture|act|token) of goodwill\b' },
    @{ n = 'stagger : vacillement'; en = '\bstagger'; r = '\bétourdi'; not = '\bstun' },
    @{ n = 'helixien : hélixien'; en = '\bhelixien'; r = '(?-i:\bhelixien)' },
    @{ n = 'cerebrex : cérébrex'; en = '\bcerebrex'; r = '\bcerebrex' },
    @{ n = 'charge lance : lance-charges (masculin)'; en = '\bcharge lances?\b'; r = '\b(?:la|une|cette|sa) lance-charges|lances? à charges?' },
    @{ n = 'mental break : crise de nerfs'; en = '\bmental (?:breaks?|states?)\b'; r = 'crises? mentales?|effondrements? menta|\ben dépression' },
    @{ n = 'point defense : défense rapprochée'; en = '\bpoint[ -]defen[sc]e'; r = 'défenses? (?:\w+ )?ponctuelles?|défenses? de point\b' },
    @{ n = 'darklight : lumière sombre (torche et brasero : « tamisé »)'; en = '\bdarklight'; r = 'lumières? (?:tamisée|noire|obscure)s?' },
    @{ n = 'transport pod : capsule de transport'; en = '\btransport pods?\b'; r = '(?:modules?|nacelles?) de transport' },
    @{ n = 'power armor : armure assistée'; en = '\bpower(?:ed)? armou?rs?\b'; r = 'armures? (?:motorisée|énergétique)s?' },
    # terms decided for the 4th PR to the official translation, applied to the pack on 27/12/2026
    @{ n = 'deathrest : repos de la mort'; en = '\bdeath ?rest'; r = 'torpeurs?\b|repos mortel' },
    @{ n = 'deathrest casket : cercueil médicalisé'; en = '\bdeath ?rest caskets?\b'; r = 'cercueils? de repos' },
    @{ n = 'persona weapon : arme consciente'; en = '\bpersona weapons?\b|\bbladelink weapons?\b'; r = 'armes? intelligentes?' },
    @{ n = 'sight sensor : capteur optique'; en = '\b(?:sight|visual) sensors?\b'; r = 'capteurs? (?:visuels?|de vis(?:ion|ée))' },
    @{ n = 'hearing sensor : capteur sonore'; en = '\b(?:hearing|auditory|audio|sound) sensors?\b'; r = 'capteurs? auditifs?' },
    @{ n = 'neural supercharge : suralimentation neuronale'; en = '\bneural supercharge\b'; r = 'surcharges? neuronales?' },
    @{ n = 'flashstorm : tempête d''éclairs'; en = '\bflash ?storms?\b'; r = '\borages?\b' },
    @{ n = 'inferno cannon : canon incendiaire'; en = '\binferno cannons?\b'; r = 'canons? inferno' },
    @{ n = 'dropship : navette de largage'; en = '\bdropships?\b'; r = 'capsules? de largage'; not = '\bdrop pods?\b' },
    @{ n = 'cargo pod : capsule de cargaison'; en = '\bcargo pods?\b'; r = 'capsules? de cargo\b' },
    @{ n = 'mech drop beacon : balise de largage mécanoïde'; en = '\bmech drop beacons?\b'; r = 'balises? mécanoïdes?' },
    @{ n = 'ancient stove : ancienne cuisinière'; en = '\bancient stoves?\b'; r = '\bpoêles?\b' },
    @{ n = 'ancient (lieu, objet, mercenaire) : ancien, avant le nom'; en = '\bancient (?:mercenar|complex|vent|lamp|concrete|tank|crate|shel)'; r = '\bantiques?\b'; not = '\bancient dangers?\b' }
)
foreach ($pr in $pairRules) {
    $pr.enRx = [regex]::new($pr.en, 'IgnoreCase, Compiled'); $pr.frRx = [regex]::new($pr.r, 'IgnoreCase, Compiled')
    if ($pr.not) { $pr.notRx = [regex]::new($pr.not, 'IgnoreCase, Compiled') }
}
$pairAnyRx = [regex]::new((($pairRules | ForEach-Object { '(?:' + $_.r + ')' }) -join '|'), 'IgnoreCase, Compiled')   # quick filter

$enRx = [regex]::new('<!-- EN: (.*?) -->(?:\s*<!--(?:(?!-->)[\s\S])*-->)*\s*<([A-Za-z0-9_.\-]+)>', 'Compiled')

# ---------- glossary (Glossaire.csv, statut validé / officiel): English term -> expected French term(s)
# "a / b / c" pairs with "x / y / z" when the counts match. A French term is found when each of its words
# (articles and prepositions left out) appears by its stem (word minus its last 2 letters: plural, feminine).
$glossary = @{}
$stop = @{}; foreach ($w in 'de','du','des','la','le','les','l','d','à','au','aux','en','et','par','pour','un','une','sur','dans','e') { $stop[$w] = 1 }
# Scope: a row applies to the mods named in its "mods" column (name or packageId containing the name; aliases
# below); a row of the base game or a DLC, or without mods, applies everywhere. A term chosen for one mod
# (« the corps » → « le Corps » in DMS) would otherwise be reported in every mod using the English words.
$modKeys = @{}
foreach ($f in $families) { foreach ($m in $f.mods) { $modKeys[$m.packageId.ToLowerInvariant()] = (($m.name + ' ' + $m.packageId).ToLowerInvariant() -replace '[^a-z0-9]', '') } }
# A name of the "mods" column matches a mod when the whole name is in its name or packageId, or else when each of
# its words is (« DMS Expedition », « VFE Settlers » : abbreviations below; several spellings per abbreviation).
$alias = @{ 'dms' = @('deadmanswitch', 'dms'); 'vpe' = @('vpsycast', 'vpe', 'psycast'); 'vfe' = @('vanillafactionsexpanded', 'vfe')
    'vre' = @('vanillaracesexpanded', 'vre'); 'vqe' = @('vanillaquestsexpanded', 'vqe'); 'vge' = @('gravship', 'vge'); 'vve' = @('vanillavehiclesexpanded', 'vve')
    'epoe' = @('expandedprosthetics', 'epoe'); 've' = @('vanilla', 've'); 'fsf' = @('frozensnowfox', 'fsf'); 'vce' = @('vanillacooking', 'vce', 'vcook')
    'vte' = @('vanillatraitsexpanded', 'vte'); 'aoba' = @('aoba'); 'mo' = @('mo'); 'vbe' = @('vanillabooks', 'vbe', 'vbooks') }
$globalRx = '(?i)^\s*$|\b(?:core|royalty|ideology|biotech|anomaly|odyssey|officiel|jeu de base|général|plusieurs mods|tous)\b'
$unscoped = @{}
function Get-Scope([string]$mods) {
    if ($mods -match $globalRx) { return $null }   # everywhere
    $mods = $mods -replace '\(.*?\)', ''   # « Vanilla Animals Expanded (base, Endangered) »: not mod names
    $set = @{}
    foreach ($tok in ($mods -split '[,;/+]| et ')) {
        $raw = ($tok -replace '\(.*?\)', '').ToLowerInvariant()
        $t = $raw -replace '[^a-z0-9]', ''
        if ($t.Length -lt 2) { continue }
        $alts = if ($alias[$t]) { $alias[$t] } else { @($t) }
        $hit = @($modKeys.Keys | Where-Object { $key = $modKeys[$_]; @($alts | Where-Object { $key.Contains($_) }).Count })
        if (-not $hit.Count) {
            $words = @($raw -split '[^a-z0-9]+' | Where-Object { $_.Length -ge 2 -and $_ -notin 'the', 'and', 'of', 'with', 'mod', 'mods' })
            if ($words.Count -ge 2) {
                $hit = @($modKeys.Keys | Where-Object { $key = $modKeys[$_]
                    -not @($words | Where-Object { $w = $_; $alts = if ($alias[$w]) { $alias[$w] } else { @($w) }; -not @($alts | Where-Object { $key.Contains($_) }).Count }).Count })
            }
        }
        if ($hit.Count) { foreach ($h in $hit) { $set[$h] = 1 } } else { $script:unscoped[$tok.Trim()] = 1 }
    }
    return $set
}
$glossRows = @(Import-Csv (Join-Path $root 'Glossaire.csv') -Delimiter ';' -Encoding UTF8)
# « méca » validated in the glossary for some mods (« neurofibre méca », EBSG « mécas ×»): not flagged there
$mecaOk = @{}
foreach ($g in $glossRows) {
    if ($g.statut -in 'validé', 'officiel' -and $g.francais -match '(?i)\bmécas?\b') { $s = Get-Scope $g.mods; if ($s) { foreach ($m in $s.Keys) { $mecaOk[$m] = 1 } } }
}
foreach ($g in $glossRows) {
    if ($g.statut -notin 'validé', 'officiel') { continue }
    # French that is a note rather than a term (« noms validés le 30/11… », « carrelage marbré en {matériau} »)
    if ($g.francais -match '[{}0-9]|gardé en anglais') { continue }
    $scope = Get-Scope $g.mods
    # generic terms, checked in every mod (07/12/2026, user's request): rows marked « générique » in the portee column
    # (coined names of materials and resources that other mods reuse: deepchem, astrofuel, vaccolithe…; not common
    # words such as glass, sewage, prefab, which make false leads in descriptions), and the rows whose French is the
    # official term (a row that departs from the official term on purpose stays limited to its mods)
    $generic = $g.portee -match 'g.n.rique'
    # a generic or official term is found when one of its words is there (« capsules de récompense » for drop pods:
    # the same thing, worded for the context); a wholly different word is still reported (« astrocarburant », « vide »)
    $any = $generic -or ($g.officiel -and $g.officiel.Trim() -eq $g.francais.Trim())
    if ($any) { $scope = $null }
    if ($scope -ne $null -and $scope.Count -eq 0) { continue }   # mods of the row not found: not checked (listed at the end)
    $ens = @($g.anglais -split '\s+/\s+'); $frs = @($g.francais -split '\s+/\s+')
    if ($ens.Count -ne $frs.Count) { continue }
    # a list whose items share a word written once (« partie de main / de pied / de doigt en réseau ») cannot be paired
    if ($ens.Count -gt 1 -and @($frs | Where-Object { $_ -match "^(?:de|d'|du|des|en|à) " }).Count) { continue }
    for ($i = 0; $i -lt $ens.Count; $i++) {
        $e = ($ens[$i] -replace '\s*\([^)]*\)', '').Trim().ToLowerInvariant()
        $f = ($frs[$i] -replace '\([^)]*\)', '').Trim().ToLowerInvariant()
        # a qualifier in the English limits the term to a context when it is translated by one word
        # ("body part (reclaimed)" -> « pièce » in Reclaim, Reuse, Recycle only); "void touched (trait)" stays checked
        if ($ens[$i] -match '\(' -and $f -notmatch ' ') { continue }
        # one English word ("layer", "tile", "make") has several senses depending on the mod: too many false leads
        # (826 on 4 mods, 06/12/2026); terms of two words or more only
        # (except generic rows: coined names, one sense; a name kept in English, « deepchem », is checked too)
        if ($e -notmatch " " -and -not $generic) { continue }
        if ($e.Length -lt 4 -or $f.Length -lt 3 -or ($e -eq $f -and -not $generic) -or $e -match '[«»=,;:…"]' -or $f -match '[«»=,;:…"]' -or $e -notmatch '^[a-z][a-z'' -]*$') { continue }
        if (-not $glossary.ContainsKey($e)) { $glossary[$e] = New-Object System.Collections.Generic.List[object] }
        foreach ($fa in ($f -split '\s+ou\s+')) {   # « arme consciente ou arme liée »: either one
            $stems = @($fa -split "[\s'’-]+" | Where-Object { $_ -and -not $stop[$_] -and $_.Length -ge 3 } |
                ForEach-Object { if ($_.Length -ge 5) { $_.Substring(0, $_.Length - 2) } else { $_ } })
            if (-not $stems.Count) { continue }
            $same = $glossary[$e] | Where-Object { $_.fr -eq $fa } | Select-Object -First 1
            if (-not $same) { $glossary[$e].Add([pscustomobject]@{ fr = $fa; stems = $stems; scope = $scope; any = $any }) }
            else {
                if ($any) { $same.any = $true }
                if ($same.scope -ne $null) { if ($scope -eq $null) { $same.scope = $null } else { foreach ($k in $scope.Keys) { $same.scope[$k] = 1 } } }
            }
        }
    }
}
# Terms rejected in the glossary remarks (« pas « stellique » », « « fané » écarté », « remplace « … » »,
# « plutôt que « chien » »): reported only when the English of the entry has the row's English term, so a common
# rejected word (« chien », « nid ») is not reported everywhere.
$rejected = New-Object System.Collections.Generic.List[object]
foreach ($g in $glossRows) {
    if ($g.statut -notin 'validé', 'officiel', '') { continue }
    $note = (@($g.remarque, $g.contexte, $g.statut, $g.date) -join ' ')
    $bad = @()
    foreach ($m in [regex]::Matches($note, '(?i)(?:\bpas|\bjamais|\bremplace(?: l''usage)?|plutôt que|\bécarte|\bnon)\s+«\s*([^»]+?)\s*»')) { $bad += $m.Groups[1].Value }
    foreach ($m in [regex]::Matches($note, '«\s*([^»]+?)\s*»\s*(?:,[^«»]*)?\bécarté')) { $bad += $m.Groups[1].Value }
    $bad = @($bad | ForEach-Object { $_ -split '\s*/\s*|\s*,\s*' } | ForEach-Object { $_.Trim().ToLowerInvariant() } |
        Where-Object { $_.Length -ge 3 -and $g.francais.ToLowerInvariant() -notmatch [regex]::Escape($_) })
    # a term rejected by one row but validated by another for some mods (« mécha » : écarté for Core mechanoids,
    # chosen for the Aoba series) is not reported in those mods; validated everywhere: not reported at all
    $except = @{}
    foreach ($b in @($bad)) {
        $bRx = '(?i)(?<![\w-])' + [regex]::Escape($b) + '(?![\w-])'
        foreach ($o in $glossRows) {
            if ($o -eq $g -or $o.statut -notin 'validé', 'officiel' -or $o.francais -notmatch $bRx) { continue }
            $os = Get-Scope $o.mods
            if ($os -eq $null) { $bad = @($bad | Where-Object { $_ -ne $b }); break }
            foreach ($k in $os.Keys) { $except[$k] = 1 }
        }
    }
    if (-not $bad.Count) { continue }
    $ensR =@($g.anglais -split '\s*/\s*' | ForEach-Object { ($_ -replace '\s*\([^)]*\)', '').Trim() } | Where-Object { $_.Length -ge 3 })
    if (-not $ensR.Count) { continue }
    $rejected.Add([pscustomobject]@{
        en = [regex]::new('(?i)(?<![\w-])(?:' + (($ensR | ForEach-Object { [regex]::Escape($_) }) -join '|') + ')(?:s|es)?(?![\w-])')
        bad = [regex]::new('(?i)(?<![\w-])(?:' + (($bad | ForEach-Object { [regex]::Escape($_) }) -join '|') + ')(?![\w-])')
        # scope of the row (mods column); a qualifier in the English (« (schedule) », « (VVE) ») or a one-word
        # rejected term is only checked on short texts (labels), not in descriptions (« tout », « récupération »)
        scope = (Get-Scope $g.mods); except = $except; short = ($g.anglais.Contains('(') -or -not ($bad | Where-Object { $_.Contains(' ') }))
        label = "« $($g.anglais) » → « $($g.francais) », écarté : « $($bad -join ' », « ') »" })
}

$glossRx = $null
if ($glossary.Count) {
    $alt = ($glossary.Keys | Sort-Object Length -Descending | ForEach-Object { [regex]::Escape($_) }) -join '|'
    $glossRx = [regex]::new("(?<![\w-])($alt)(?:s|es)?(?![\w-])", 'IgnoreCase, Compiled')
}

# ---------- official translation (Officiel.csv): (type, field shape, English) -> official French texts
# Same key shape as --fill-official (OfficialFill.Shape: "defName.a.b.c" -> "a/c"); list items and Keyed left out.
function Get-Shape([string]$key) { $p = $key.Split('.'); if ($p.Length -le 2) { $p[-1] } else { $p[1] + '/' + $p[-1] } }
# (PowerShell 5.1 reads curly quotes as string delimiters: written as \u escapes in the regexes)
$normQ = '[' + [char]0x00AB + [char]0x00BB + [char]0x201C + [char]0x201D + '"]'; $normA = [string][char]0x2019; $normS = '[' + [char]0x00A0 + [char]0x202F + ']'
function Get-Norm([string]$s) { (($s -replace $normS, ' ' -replace $normQ, '"' -replace $normA, "'" -replace '\s+', ' ').Trim().TrimEnd('.')).ToLowerInvariant() }
$official = @{}
foreach ($o in (Import-Csv (Join-Path $root 'Officiel.csv') -Delimiter ';' -Encoding UTF8)) {
    if ($o.type -eq 'Keyed' -or $o.champ -match '^\d+$' -or $o.francais -match "`n") { continue }
    $ok = "$($o.type)|$(Get-Shape $o.cle)|$($o.anglais)"
    if (-not $official.ContainsKey($ok)) { $official[$ok] = New-Object System.Collections.Generic.List[string] }
    $official[$ok].Add($o.francais)
}
# official names of ancient things with « antique » (short labels: « barrière de béton antique », « garnison antique »)
$offAntiqueNames = @(Import-Csv (Join-Path $root 'Officiel.csv') -Delimiter ';' -Encoding UTF8 |
    Where-Object { $_.anglais -match '(?i)^ancient ' -and $_.francais -match '(?i)\bantiques?\b' -and $_.francais.Length -le 40 } |
    ForEach-Object { ($_.francais -replace '\s*\(.*$', '').Trim().ToLowerInvariant() } | Select-Object -Unique)
$offAntique = if ($offAntiqueNames.Count) { [regex]::new('(?i)(?:' + (($offAntiqueNames | ForEach-Object { [regex]::Escape($_) + 's?' }) -join '|') + ')', 'Compiled') } else { $null }
$offExcluded = @{}
foreach ($x in (Import-Csv (Join-Path $root 'Remplissage_exclusions.csv') -Delimiter ';' -Encoding UTF8)) { if ($x.source -eq 'officiel') { $offExcluded["$($x.type)|$($x.anglais)"] = 1 } }
# official phrases that hold a glossary term and are translated without it (« chemfuel powered generator » →
# « groupe électrogène »): a text with the phrase and its official translation is not reported for the term
$glossOff = @{}
if ($glossRx) {
    foreach ($ok in $official.Keys) {
        $oen = $ok.Substring($ok.LastIndexOf('|') + 1)
        foreach ($gm in $glossRx.Matches($oen)) {
            $term = $gm.Groups[1].Value.ToLowerInvariant()
            if ($oen.ToLowerInvariant() -eq $term) { continue }
            if (-not $glossOff.ContainsKey($term)) { $glossOff[$term] = @{} }
            foreach ($ofr in $official[$ok]) { $glossOff[$term][$oen.ToLowerInvariant()] = (Get-Norm $ofr) }
        }
    }
}
$glossFr = @{}   # English -> French validated in the glossary (a validated choice wins over the official text)
foreach ($g in (Import-Csv (Join-Path $root 'Glossaire.csv') -Delimiter ';' -Encoding UTF8)) { if ($g.anglais) { $glossFr[$g.anglais.ToLowerInvariant()] += @(Get-Norm $g.francais) } }

$findings = New-Object System.Collections.Generic.List[object]
# masculine word and feminine ending that do not add up to a French word (fier + ère, nerveux + se, muet + e...)
$gluedRx = '(?i)(?<![\p{L}])(?<m>(?:[\p{L}'']*(?:x(?=\{[^{}]*:\s*se)|er(?=\{[^{}]*:\s*(?:ère|e)\s*\})|eur(?=\{[^{}]*:\s*(?:rice|euse|se)\s*\})|f(?=\{[^{}]*:\s*ve)|(?:[eo]n|el|et)(?=\{[^{}]*:\s*e\s*\}))|(?:qu'')?il(?=\{[^{}]*:\s*(?:le|elle)\s*\})|le(?=\{[^{}]*:\s*la\s*\})))\{[A-Za-z]+_gender\s*\?\s*:\s*(?<f>[\p{L}]+)\s*\}'
function Add-Finding($point, $detail, $mod, $type, $file, $key, $value) {
    $k = "$point|$mod|$key"
    $isKept = $kept.ContainsKey($k)
    if ($isKept) { $script:keptSeen[$k] = 1 }
    if ($isKept -and -not $IncludeKept) { $script:keptCount++; return }
    $v = if ($value.Length -gt 200) { $value.Substring(0, 200) + '…' } else { $value }
    $findings.Add([pscustomobject]@{ point = $point; detail = $detail; famille = $familyOf[$mod]; packageId = $mod
        type = $type; fichier = $file; cle = $key; valeur = $v; garde = $(if ($isKept) { 'oui' } else { '' }) })
}
$keptCount = 0; $keptSeen = @{}
$cons = @{}
$consFields = 'label', 'labelShort', 'shortLabel', 'labelPlural', 'labelNoun', 'labelNounPretty', 'pawnLabel', 'pawnsPlural', 'gerundLabel', 'verb', 'gerund'

# ---------- broken encoding
# UTF-8 bytes decoded as Windows-1252 (C3 A9 shown as two characters instead of e-acute, E2 80 99 for the apostrophe,
# C5 93 for oe) or invalid bytes (U+FFFD). The regex is built from code points so that no typographic quote ends a PowerShell string.
# Windows-1252 characters of the bytes 0x80-0x9F, written as code points
$cp1252High = -join (@(0x20AC,0x201A,0x0192,0x201E,0x2026,0x2020,0x2021,0x02C6,0x2030,0x0160,0x2039,0x0152,0x017D,
    0x2018,0x2019,0x201C,0x201D,0x2022,0x2013,0x2014,0x02DC,0x2122,0x0161,0x203A,0x0153,0x017E,0x0178) | ForEach-Object { [char]$_ })
$mojibakeRx = [string][char]0xC3 + '[\x80-\xBF' + $cp1252High + ']|' + [char]0xC2 + '[\xA0-\xBF]|' + [char]0xE2 + [char]0x20AC + '|' + [char]0xC5 + '[' + [char]0x201C + [char]0x2019 + ']|' + [char]0xFFFD
function Get-MojibakeDetail([string]$text) {
    $m = [regex]::Match($text, $mojibakeRx)
    if ($m.Value -eq [string][char]0xFFFD) { return 'octets invalides (caractère de remplacement U+FFFD)' }
    $shown = $m.Value.Replace([string][char]0xA0, '[insécable]')
    try {
        $fixed = [Text.Encoding]::UTF8.GetString([Text.Encoding]::GetEncoding(1252).GetBytes($m.Value + $text.Substring($m.Index + $m.Length, [Math]::Min(1, $text.Length - $m.Index - $m.Length))))
        return "UTF-8 lu en Windows-1252 : « $shown » (probablement « $($fixed.Substring(0,1)) »)"
    } catch { return "UTF-8 lu en Windows-1252 : « $shown »" }
}

# ---------- 24/12/2026: checks drawn from the Biomes! batch and the pull requests to the official translation
# elision: "manuel de animaux", "Le élévateur". Lower-case words only (names: the game or the sentence decides), h excluded (aspirated)
$elisionRx = '(?<![\w''-])(?:[Dd]e|[Ll]e|[Ll]a|[Nn]e|[Qq]ue|[Ss]e|[Jj]e|[Mm]e|[Jj]usque|[Ll]orsque|[Pp]uisque) (?!onz|oui\b|ouistiti|uhlan|ululement|un\b|une\b|ou\b|unième|yaourt|yacht)[aàâeéèêëiîïoôuùûœæ][\w'']'
# doubled word: "Un un lit"
$doubledRx = '(?i)(?<![\w''-])(de|la|le|les|des|un|une|du|et|à|en|dans|pour|sur|est|que|qui|au|par|avec) \1(?![\w''-])'
# feminine body part or vehicle part followed by the masculine "droit": "nageoire droit"
$sideRx = '(?<![\w-])(?:patte|jambe|griffe|nageoire|aile|oreille|main|corne|épaule|antenne|pince|défense|hanche|joue|narine|mandibule|roue|tourelle|porte|clavicule|épine|faux|serre|cuisse|côte|orbite)(?: (?:avant|arrière|médiane|centrale|latérale|supérieure|inférieure|antérieure|postérieure))* droit(?!\w)'
# unique weapon adjectives: the gender of the noun is unknown (Conventions §1), gender-marked single words only
$traitAdjRx = '^[\w-]*(?:ant|ante|ent|ente|eux|euse|if|ive|al|ale|el|elle|é|ée|eur|euse|ais|aise|ois|oise|ard|arde|it|ite|in|ine|u|[^qg]ue|on|onne|er|ière|et|ette|ert|erte|ort|orte|ond|onde|and|ande)$'
$traitAdjOk = '^(?:tranquille|sale|illicite|porte-bonheur|granite|graphite|émérite|insolite|marine|solite|élite|satellite)$'
# article written before a symbol whose gender the rule cannot know ("du [weapon_type]"): symbol neither defined in the file nor gendered by its name
$fixedArtRx = '(?<![\w''])(?:[Ll]e|[Ll]a|[Dd]u|[Aa]u|[Uu]ne?|[Cc]et?|[Cc]ette) \[(\w*(?:_label|_noun|_type|Label|LabelSingle|Name|_name|_kind))\]'

# ---------- 27/12/2026: official terms inside sentences, changed numbers, lost paragraphs
# The check "Officiel" above only compares short texts with the same English; a term quoted in a description (« growing
# zone » written « zone de culture », « cargo pod ») went unseen. Terms: labels of 2 or 3 words of Officiel.csv, not in the
# glossary (checked above). A term is reported only when the pack mostly follows the official wording (40 % of misses at
# most, 3 uses or more): below that, the words have another sense or the wording depends on the text. The counts need the
# whole pack: a full run writes them in Inventaire\Termes_officiels_phrases.csv, a run with -Only reads them there.
Add-Type -TypeDefinition @'
using System; using System.Collections.Generic; using System.Globalization; using System.Linq; using System.Text; using System.Text.RegularExpressions;
public class OffHit { public string Term; public bool Ok; }
public static class OffTerms {
    static readonly Dictionary<string, List<string[]>> T = new Dictionary<string, List<string[]>>();
    public static readonly Dictionary<string, string> French = new Dictionary<string, string>();
    static readonly HashSet<string> Stop = new HashSet<string>("de du des la le les un une a au aux en et l d pour par sur dans".Split(' '));
    static readonly Regex Word = new Regex("[A-Za-z][A-Za-z'-]*", RegexOptions.Compiled);
    static readonly Regex Dig = new Regex(@"\d+(?:\.\d+)?", RegexOptions.Compiled);
    static readonly Regex Imperial = new Regex(@"feet|foot|inch|mile|pound|\blbs?\b|\u00B0F|\bft\b|gallon|\d ?[ap]m\b|\d+(?:st|nd|rd|th)\b", RegexOptions.Compiled | RegexOptions.IgnoreCase);
    public static string Fold(string s) {
        var b = new StringBuilder(); foreach (char c in s.ToLowerInvariant().Replace("\u0153", "oe").Normalize(NormalizationForm.FormD)) if (CharUnicodeInfo.GetUnicodeCategory(c) != UnicodeCategory.NonSpacingMark) b.Append(c);
        return b.ToString();
    }
    public static void Add(string en, string fr) {
        var st = Regex.Split(Fold(fr), "[^a-z0-9]+").Where(w => w.Length > 2 && !Stop.Contains(w)).Select(w => w.Length >= 5 ? w.Substring(0, w.Length - 2) : w).ToArray();
        if (st.Length == 0) return; List<string[]> l; if (!T.TryGetValue(en, out l)) { T[en] = l = new List<string[]>(); French[en] = fr; } l.Add(st);
    }
    public static int Count { get { return T.Count; } }
    // terms of the English text; a term written with capitals inside a sentence, or kept in English, is a mod or proper name
    public static List<OffHit> Find(string en, string fr) {
        var r = new List<OffHit>(); var ms = Word.Matches(en); string folded = null; var seen = new HashSet<string>(); int covered = -1;
        for (int i = 0; i < ms.Count; i++) for (int n = 3; n >= 2; n--) {
            if (i + n > ms.Count || i + n - 1 <= covered) continue;
            int a = ms[i].Index, z = ms[i + n - 1].Index + ms[i + n - 1].Length; string g = en.Substring(a, z - a).ToLowerInvariant(); List<string[]> l;
            if (!T.TryGetValue(g, out l)) { if (!g.EndsWith("s")) continue; g = g.Substring(0, g.Length - 1); if (!T.TryGetValue(g, out l)) continue; }
            covered = i + n - 1; if (!seen.Add(g)) continue;
            if (a > 0 && char.IsUpper(en[a]) && char.IsUpper(en[ms[i + 1].Index]) && Regex.IsMatch(en.Substring(0, a), @"[a-z,] $")) continue;
            if (folded == null) folded = Fold(fr); if (folded.Contains(g)) continue;
            r.Add(new OffHit { Term = g, Ok = l.Any(st => st.All(w => folded.Contains(w))) });
        }
        return r;
    }
    static List<string> Nums(string s, bool french) {
        s = Regex.Replace(s, @"\\u[0-9A-Fa-f]{4}|<[^>]*>|\{[^}]*\}|\[[^\]]*\]|\\n", " ");
        s = Regex.Replace(s, @"(?<=\d)[\u00A0\u202F ](?=\d{3}(?!\d))", ""); if (!french) s = Regex.Replace(s, @"(?<=\d),(?=\d{3}(?!\d))", ""); s = Regex.Replace(s, @"(?<=\d),(?=\d)", ".");
        s = Regex.Replace(s, @"(?<=\d)\s?k\b", "000", RegexOptions.IgnoreCase); s = Regex.Replace(s, @"(?<!\d)\.(?=\d)", "0.");
        return Dig.Matches(s).Cast<Match>().Select(m => decimal.Parse(m.Value.Length > 20 ? "0" : m.Value, CultureInfo.InvariantCulture).ToString("0.######", CultureInfo.InvariantCulture)).ToList();
    }
    static string Digits(List<string> l) { return new string(string.Concat(l.Select(x => x.StartsWith("0.") ? x.Substring(2) : x)).Where(char.IsDigit).OrderBy(c => c).ToArray()); }
    // a number of the English replaced by another one; same digits written otherwise (« .308 », « ADAR215 » / « ADAR 2-15 »): fine
    public static string Numbers(string en, string fr) {
        if (Imperial.IsMatch(en)) return null; var a = Nums(en, false); if (a.Count == 0) return null; var b = Nums(fr, true);
        var lost = a.Except(b).ToArray(); var added = b.Except(a).ToArray();
        if (lost.Length == 0 || added.Length == 0 || Digits(a) == Digits(b)) return null;
        return string.Join(", ", lost) + "|" + string.Join(", ", added);
    }
    public static int Paragraphs(string s) { return Regex.Matches(Regex.Replace(s.Trim(), @"\r?\n", @"\n"), @"(?:\\n[\s\u00A0]*){2,}").Count; }   // a run of line breaks counts once
}
'@ -ReferencedAssemblies System.Core
$offTypes = '^(?:ThingDef|HediffDef|StatDef|TerrainDef|ResearchProjectDef|NeedDef|IncidentDef|WorkTypeDef|SkillDef|TraitDef|GeneDef|PawnKindDef|DamageDef|GameConditionDef|MentalStateDef|RoomRoleDef|PawnCapacityDef|FactionDef|XenotypeDef)$'
foreach ($o in (Import-Csv (Join-Path $root 'Officiel.csv') -Delimiter ';' -Encoding UTF8)) {
    $e = $o.anglais.Trim().ToLowerInvariant()
    if ($o.champ -notmatch 'label$' -or $o.type -notmatch $offTypes -or $e.Length -lt 8 -or $e -notmatch "^[a-z][a-z'-]*(?: [a-z][a-z'-]*){1,2}$" -or $glossary.ContainsKey($e) -or
        $e -match '^(?:an?|the|no|not|is|in|on|of|to|from|by|with|at|very|be|can|has|was|will|for|as|and|this|it|all|any|too|more) |[ ](?:an?|the|of|to|in|for|and|is|by|with|from|on|at)$') { continue }
    [OffTerms]::Add($e, $o.francais)
    foreach ($gf in @($glossFr[$e])) { if ($gf) { [OffTerms]::Add($e, $gf) } }
}
$offTermFile = Join-Path $root 'Inventaire\Termes_officiels_phrases.csv'
$offUse = @{}; $offMiss = New-Object System.Collections.Generic.List[object]

# ---------- scan
$mods = Get-ChildItem $OutRoot -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'Languages\French') }
$nMods = 0; $nEntries = 0; $nSkipped = 0
foreach ($md in $mods) {
    $mod = $md.Name.ToLowerInvariant()
    $fam = $familyOf[$mod]
    if ($onlyList.Count -and -not ($onlyMods[$mod] -or ($fam -and $onlyFams[$fam]))) { continue }
    if (-not $onlyList.Count -and -not $fam -and -not $HorsPack) { $nSkipped++; continue }
    $nMods++
    $isAoba = $familyOf[$mod] -eq 'FrenchPack_Aoba'
    # base, then the conditional variants of the mod (Variantes\<X>\Languages\French)
    $frDirs = @(Join-Path $md.FullName 'Languages\French') + @(Get-ChildItem (Join-Path $md.FullName 'Variantes') -Directory -ErrorAction SilentlyContinue |
        ForEach-Object { Join-Path $_.FullName 'Languages\French' } | Where-Object { Test-Path $_ })
    foreach ($frDir in $frDirs) {
    foreach ($fi in (Get-ChildItem $frDir -Recurse -File -Filter *.xml)) {
        $rel = $fi.FullName.Substring($frDir.Length + 1)
        $type = if ($rel -match '^DefInjected\\([^\\]+)\\') { $Matches[1] } elseif ($rel -like 'Keyed\*') { 'Keyed' } else { '' }
        $txt = [IO.File]::ReadAllText($fi.FullName, [Text.Encoding]::UTF8)
        # English of each key: "<!-- EN: … -->" above it (other comments may sit between)
        $enOf = @{}
        foreach ($m in $enRx.Matches($txt)) { $enOf[$m.Groups[2].Value] = [Net.WebUtility]::HtmlDecode($m.Groups[1].Value) }
        $txt = [regex]::Replace($txt, '(?s)<!--.*?-->', '')
        $txt = [regex]::Replace($txt, '<rep><path>([^<]*)</path><trans>([^<]*)</trans></rep>', '<$1>$2</$1>')   # clé non valide en balise (extracteur)
        $vals = [ordered]@{}
        foreach ($m in [regex]::Matches($txt, '<([A-Za-z0-9_.\-]+)>([^<]*)</\1>')) {
            if ($m.Groups[1].Value -ne 'li') { $vals[$m.Groups[1].Value] = $m.Groups[2].Value }
        }
        foreach ($m in [regex]::Matches($txt, '<([A-Za-z0-9_.\-]+)>\s*((?:<li>[^<]*</li>\s*)+)</\1>')) {
            $i = 0
            foreach ($li in [regex]::Matches($m.Groups[2].Value, '<li>([^<]*)</li>')) { $vals["$($m.Groups[1].Value)[$i]"] = $li.Groups[1].Value; $i++ }
        }
        foreach ($k in $vals.Keys) {
            $v = $vals[$k]
            if ($v -eq 'TODO' -or $v -eq '') { continue }
            $nEntries++
            $field = if ($k -match '\.([A-Za-z]+)(?:\[\d+\])?$') { $Matches[1] } else { '' }
            # broken encoding (08/12/2026): UTF-8 read as Windows-1252 then saved again, or invalid UTF-8 bytes
            if ($v -cmatch $mojibakeRx) { Add-Finding 'Encodage' (Get-MojibakeDetail $v) $mod $type $rel $k $v }
            # doubled backslash before n: the game shows a stray backslash (25/12/2026)
            if ($v.Contains('\\n') -and -not ($enOf[$k] -and $enOf[$k].Contains('\\n'))) { Add-Finding 'Syntaxe' 'barre oblique en double devant n' $mod $type $rel $k $v }
            # interface text in lower case where the English has a capital (25/12/2026); report strings and full sentences left out
            if ($type -eq 'Keyed' -and $enOf[$k] -and $v.Length -le 40 -and $enOf[$k].Trim() -cmatch '^[A-Z][a-z]' -and $v -cmatch '^\p{Ll}' -and $k -notmatch 'Report') {
                Add-Finding 'Majuscules de l''interface' ("minuscule, anglais « " + $enOf[$k].Trim() + ' »') $mod $type $rel $k $v
            }
            # syntax
            if ($v -match '§|\}P\{') { Add-Finding 'Syntaxe' 'raccourci non développé (§, }P{)' $mod $type $rel $k $v }
            foreach ($g in [regex]::Matches($v, '\{([A-Za-z]+)_gender\s*\?([^{}]*)\}')) {
                if ($g.Groups[2].Value -notmatch ':') { Add-Finding 'Syntaxe' '{X_gender ? …} sans « : »' $mod $type $rel $k $v }
            }
            # 25/12/2026: feminine ending glued after the full masculine word (« qu'il{X_gender ? : le} » gives « qu'ille »)
            foreach ($g in [regex]::Matches($v, $gluedRx)) { Add-Finding 'Syntaxe' ('féminin mal assemblé : « ' + $g.Groups['m'].Value + $g.Groups['f'].Value + ' »') $mod $type $rel $k $v }
            if (([regex]::Matches($v, '\{')).Count -ne ([regex]::Matches($v, '\}')).Count) { Add-Finding 'Syntaxe' 'accolades non appariées' $mod $type $rel $k $v }
            if (([regex]::Matches($v, '\[')).Count -ne ([regex]::Matches($v, '\]')).Count) { Add-Finding 'Syntaxe' 'crochets non appariés' $mod $type $rel $k $v }
            if ($v -cmatch '(?:^|[\s(«])[Ss]''[\[{][A-Za-z]+_pronoun') { Add-Finding 'Syntaxe' 'S''[X_pronoun] (donne « S''elle »)' $mod $type $rel $k $v }
            if ($v -cmatch '[\[{][A-Za-z]+_objective[\]}] (?:a|ai|as|avait|ont) ') { Add-Finding 'Syntaxe' '[X_objective] devant l''auxiliaire (« la a »)' $mod $type $rel $k $v }
            if ($v -cmatch '\bTODO\b') { Add-Finding 'Syntaxe' 'TODO dans un texte' $mod $type $rel $k $v }
            # 24/12/2026: elision, doubled word, side, unique weapon adjective, article before a symbol
            if ($v -cmatch $elisionRx) { Add-Finding 'Élision' ("« " + $Matches[0] + '… »') $mod $type $rel $k $v }
            if ($v -match $doubledRx) { Add-Finding 'Mot doublé' ("« " + $Matches[0] + ' »') $mod $type $rel $k $v }
            if ($v -match $sideRx) { Add-Finding 'Accord de côté' ("« " + $Matches[0] + ' » (droite)') $mod $type $rel $k $v }
            if ($k -match '\.traitAdjectives[.\[]' -and $v -match $traitAdjRx -and $v -notmatch $traitAdjOk) { Add-Finding 'Adjectifs d''armes uniques' 'accordé : le genre de l''arme est inconnu (« à … », « de … » ou épicène)' $mod $type $rel $k $v }
            if ($k -match 'rules(?:Strings|Raw)' -and $v -cmatch $fixedArtRx) {
                $sym = $Matches[1]
                if ($txt -notmatch ('<li>' + $sym + '(?:\(|-)')) { Add-Finding 'Article devant un symbole' "article fixe devant [$sym], de genre inconnu" $mod $type $rel $k $v }
            }
            # generated texts (25/12/2026): GenText.CapitalizeSentences puts a capital after « : » and « ... » + plain space;
            # titles, names and letter labels are left out (a capital is fine there)
            if ($k -match 'rules(?:Strings|Raw)' -and $v -match '^(.*?)(?:->|-&gt;)(.*)$' ) {
                $ruleName = $Matches[1]; $ruleText = [regex]::Replace($Matches[2], '\{[^{}]*\}', '')
                if ($ruleName -notmatch '(?i)(?:name|title\w*|label)(?:\(.*)?\s*$') {
                    $cm = [regex]::Match($ruleText, '.{0,40}[\s\u00a0]:[\s\u00a0]*(?:«[\s\u00a0])?(?:\(\*\w+\))?\p{Ll}.{0,25}')
                    if ($cm.Success) { Add-Finding 'Majuscule après deux-points' ('« …' + $cm.Value + '… »') $mod $type $rel $k $v }
                    $cm = [regex]::Match($ruleText, '.{0,40}\.\.\. \p{Ll}.{0,25}')
                    if ($cm.Success) { Add-Finding 'Majuscule après des points de suspension' ('« …' + $cm.Value + '… »') $mod $type $rel $k $v }
                }
            }
            # 24/12/2026: text cut while filling a sheet (tab inside the English): ends with a line break the English does not have,
            # or less than 45 % of a long English text
            $en0 = $enOf[$k]
            if ($en0 -and $en0 -notmatch '^\s*<li>|^\(clé ajoutée' -and $k -notmatch '\[\d+\]$') {
                if ($v -match '(?:\\n|\s)$' -and $en0 -notmatch '(?:\\n|\s)$') { Add-Finding 'Texte coupé' 'finit par un retour à la ligne, pas l''anglais' $mod $type $rel $k $v }
                elseif ($en0.Length -gt 80 -and $v.Length -lt 0.45 * $en0.Length) { Add-Finding 'Texte coupé' "$($v.Length) caractères pour $($en0.Length) en anglais" $mod $type $rel $k $v }
            }
            if ($en0 -and $en0 -notmatch '^\s*<li>|^\(clé ajoutée' -and $k -notmatch '\[\d+\]$|rulesStrings') {
                # 27/12/2026: official term inside a sentence (reported after the scan), changed number, lost paragraph
                $vd = [Net.WebUtility]::HtmlDecode($v)
                foreach ($oh in [OffTerms]::Find($en0, $vd)) {
                    if (-not $offUse.ContainsKey($oh.Term)) { $offUse[$oh.Term] = @(0, 0) }
                    $offUse[$oh.Term][0]++
                    if (-not $oh.Ok) { $offUse[$oh.Term][1]++; $offMiss.Add([pscustomobject]@{ t = $oh.Term; mod = $mod; type = $type; rel = $rel; k = $k; v = $v }) }
                }
                $nb = [OffTerms]::Numbers($en0, $vd)
                if ($nb) { $nb = $nb.Split('|'); Add-Finding 'Nombre changé' ("anglais « $($nb[0]) », français « $($nb[1]) »") $mod $type $rel $k $v }
                $pe = [OffTerms]::Paragraphs($en0); $pf = [OffTerms]::Paragraphs($vd)
                if ($pe -gt $pf) { Add-Finding 'Paragraphes perdus' "$pf saut(s) de paragraphe pour $pe en anglais" $mod $type $rel $k $v }
            }
            # terms
            foreach ($tr in $termRules) {
                if ($v -match $tr.r) { if ($mecaOk[$mod] -and $tr.n -like 'méca *') { continue }; if ($tr.n -eq 'tiret long') { Add-Finding 'Tiret long' $tr.n $mod $type $rel $k $v } else { Add-Finding 'Termes' $tr.n $mod $type $rel $k $v } }
            }
            if (-not $isAoba -and $v -match '(?i)\bméchas?\b') { Add-Finding '« mécha » hors série Aoba' 'mécha hors famille Aoba (mécanoïde)' $mod $type $rel $k $v }
            if ($field -eq 'cooldownEndedMessage' -and $v -match 'prêt') { Add-Finding 'Termes' 'navette : tournure neutre « peut de nouveau décoller »' $mod $type $rel $k $v }
            # English-based checks (key with an "EN:" comment, list items excluded)
            $en = $enOf[$k]
            if ($en -and $type -and $type -ne 'Keyed' -and $k -notmatch '\[\d+\]$') {
                $offs = $official["$type|$(Get-Shape $k)|$en"]
                # left out (tried on 07/12/2026, 1 534 leads, mostly noise there): long texts (descriptions written for
                # their own def), official texts that differ between themselves (the wording depends on the def:
                # « Ingest {0} » = « Injecter » or « Prendre »), two forms of {X_gender ? …} (equivalent wordings),
                # gene symbols (name fragments)
                if ($offs -and -not $offExcluded["$type|$en"] -and $en.Length -le 60 -and $k -notmatch '\.symbol$' -and
                    @($offs | ForEach-Object { Get-Norm $_ } | Select-Object -Unique).Count -eq 1 -and
                    -not ($v -match '_gender' -and $offs[0] -match '_gender')) {
                    $nv = Get-Norm $v
                    $gl = $glossFr[$en.ToLowerInvariant()]
                    # agreement or plural only (« désirée » / « désiré », « armure » / « armures »): same wording
                    $loose = { param($s) ((Get-Norm $s) -replace '(?:es|e|s|x)\b', '') }
                    $lv = & $loose $v
                    $same = @($offs | Where-Object { (Get-Norm $_) -eq $nv -or (& $loose $_) -eq $lv }).Count
                    # pack conventions that differ from the official text on purpose: « mécha » in Aoba, shuttle message
                    $conv = ($isAoba -and $v -match '(?i)\bméchas?\b' -and $offs[0] -match '(?i)mécanoïde') -or $field -eq 'cooldownEndedMessage' -or $field -eq 'debugLabel' -or
                        # verb of the item (« Ingest {0} » = « Injecter » for the only official syringe), fuel of the def
                        $field -in 'ingestCommandString', 'ingestReportString' -or $en -eq 'Fuel'
                    if (-not $same -and -not $conv -and -not ($gl -and $gl -contains $nv)) {
                        Add-Finding 'Officiel' ("même anglais, même champ que l'officiel : « " + (($offs | Select-Object -Unique) -join ' » ou « ') + ' »') $mod $type $rel $k $v
                    }
                }
                # consistency between mods (07/12/2026): short labels with the same English, type and field; compared
                # after the scan. Texts with an official translation are left to the check above
                elseif (-not $offs -and $en.Length -le 40 -and $field -in $consFields -and $v -notmatch '[{\[]') {
                    $ck = "$type|$field|$($en.ToLowerInvariant())"
                    if (-not $cons.ContainsKey($ck)) { $cons[$ck] = New-Object System.Collections.Generic.List[object] }
                    $cons[$ck].Add([pscustomobject]@{ mod = $mod; type = $type; rel = $rel; k = $k; v = $v; n = ((Get-Norm $v) -replace '(?:es|e|s|x)\b', '') })
                }
            }
            if ($en) {
                foreach ($rj in $rejected) { if (($rj.scope -eq $null -or $rj.scope[$mod]) -and -not $rj.except[$mod] -and -not ($rj.short -and $en.Length -gt 60) -and $rj.bad.IsMatch($v) -and $rj.en.IsMatch($en)) { Add-Finding 'Glossaire, terme écarté' $rj.label $mod $type $rel $k $v } }
                # ancient: « ancien » (« mercenaires antiques » wrong); « antique » kept for Antiquity (« grec antique »,
                # « judaïsme antique ») and for the game's « Danger antique » (official Keyed; the official text says
                # « ancien » about 170 times, « antique » about 20); the names the official text gives with « antique »
                # (« réverbère antique », « mercenaires antiques », « cheminée antique »…: $offAntique) are kept
                if ($en -match '(?i)\bancient\b' -and $v -match '(?i)\bantiques?\b' -and -not ($offAntique -and $offAntique.IsMatch($v)) -and
                    $v -notmatch '(?i)\b(?:grecs?|grecques?|romains?|romaines?|égyptiens?|égyptiennes?|antiquité|classiques?|perses?|babylonien\w*|grèce|rome|égypte|\w+[iï]smes?)\b|\bantiques? (?:grecs?|grecques?|romains?|romaines?)|\bdangers? antiques?|à l''antique|\bcultures? antiques?') {
                    Add-Finding 'Termes' 'ancient traduit « antique » (« ancien », sauf Antiquité : « grec antique »)' $mod $type $rel $k $v
                }
                # void: « néant » is Anomaly's void (monolith, cult, grey dimension); the void of space stays « vide »,
                # and gene symbols (xenotype name fragments) are not checked
                if ($en -match '(?i)\bvoid\b' -and $v -match '(?i)\bvides?\b' -and $k -notmatch '\.symbolPack\.' -and
                    $en -notmatch '(?i)\b(?:space|stars?|vacuum|gravship|comet|asteroids?|hull|spacecraft)\b') {
                    Add-Finding 'Termes' 'void traduit « vide » (officiel Anomaly : néant)' $mod $type $rel $k $v
                }
                # one-word world and belief terms, too short for the glossary check below (25/12/2026)
                if ($en -match '(?i)\bglit+er ?worlds?\b' -and $v -match '(?i)mondes?[ -](?:scintillant|paradisiaque|évolué|lumière)|glitterworlds?') {
                    Add-Finding 'Termes' 'glitterworld : monde avancé (officiel)' $mod $type $rel $k $v
                }
                if ($en -match '(?i)\brimworlds?\b' -and $v -match '(?i)\b(?:mondes?|planètes?) de (?:la )?bordure' -and $en -cnotmatch '\bRim\b') {
                    Add-Finding 'Termes' 'rimworld : monde périphérique (« la Bordure » pour the Rim)' $mod $type $rel $k $v
                }
                if ($en -match '(?i)\bideoligions?\b' -and $v -match '(?i)\bidéologies?\b' -and $en -notmatch '(?i)\bideolog(?:y|ies)\b') {
                    Add-Finding 'Termes' 'ideoligion : idéoligion (officiel)' $mod $type $rel $k $v
                }
                # terms checked against the English ($pairRules); no-break spaces read as spaces
                $vs = $v.Replace([char]0x00A0, ' ')
                if ($pairAnyRx.IsMatch($vs)) { foreach ($pr in $pairRules) {
                    if ($pr.frRx.IsMatch($vs) -and $pr.enRx.IsMatch($en) -and -not ($pr.notRx -and $pr.notRx.IsMatch($en)) -and -not ($pr.skip -and $pr.skip -eq $type)) {
                        Add-Finding 'Terme face à l''anglais' ($pr.n + ', pas « ' + $pr.frRx.Match($vs).Value + ' »') $mod $type $rel $k $v
                    }
                } }
                # validated glossary terms: the English term is in the text, its French term is not
                # gendered forms differ (« brebis », « bélier », « grande dame de guerre »)
                if ($glossRx -and $k -notmatch 'labelFemale|labelMale|leaderTitleFemale') {
                    $vl = $v.ToLowerInvariant()
                    $done = @{}
                    foreach ($gm in $glossRx.Matches($en)) {
                        $term = $gm.Groups[1].Value.ToLowerInvariant()
                        if ($done[$term]) { continue }; $done[$term] = 1
                        # the English kept as is: a mod name (« Repair Hubs », « Defensive Positions »)
                        if ($vl.Contains($term)) { continue }
                        $exp = @($glossary[$term] | Where-Object { $_.scope -eq $null -or $_.scope[$mod] })
                        if (-not $exp.Count) { continue }
                        $ok = $false
                        foreach ($e in $exp) { $miss = @($e.stems | Where-Object { -not $vl.Contains($_) }).Count; if ($miss -eq 0 -or ($e.any -and $miss -lt $e.stems.Count)) { $ok = $true; break } }
                        if (-not $ok -and $glossOff[$term]) { $enl = $en.ToLowerInvariant(); $vn = Get-Norm $v; foreach ($p in $glossOff[$term].Keys) { if ($enl.Contains($p) -and $vn.Contains($glossOff[$term][$p])) { $ok = $true; break } } }
                        if (-not $ok) { Add-Finding 'Glossaire' ("« $term » → « " + (($exp | ForEach-Object { $_.fr }) -join ' » ou « ') + ' »') $mod $type $rel $k $v }
                    }
                }
            }
            # scenarios: the list shows label / scenario.name as written (official: capital letter)
            if ($type -eq 'ScenarioDef' -and ($field -eq 'label' -or $k -match '\.scenario\.name$') -and $v -cmatch '^\p{Ll}') {
                Add-Finding 'Majuscules des scénarios' 'nom de scénario en minuscule (officiel : « Atterrissage forcé »)' $mod $type $rel $k $v
            }
            if ($type -eq 'ScenarioDef' -and $k -match '^(.*)\.scenario\.name$' -and $vals.Contains("$($Matches[1]).label") -and
                $vals["$($Matches[1]).label"] -ne 'TODO' -and $vals["$($Matches[1]).label"] -ne $v -and
                $enOf[$k] -and $enOf[$k] -eq $enOf["$($Matches[1]).label"]) {
                # PostLoad copies label only when scenario.name is empty: a name of the mod's own (VFEI2 Mercenaries / New Squad) is fine
                Add-Finding 'Scénarios' 'scenario.name différent de label au même anglais (corriger les deux)' $mod $type $rel $k $v
            }
            # capitals
            if ($field -eq 'label' -and -not $capsTypes[$type] -and -not ($type -eq 'RitualOutcomeEffectDef' -and $k -match 'outcomeChances') -and $type -ne 'Keyed' -and $v -ne 'Particule' -and $v -cmatch '^\p{Lu}\P{Lu}') {
                Add-Finding 'Majuscules des libellés' 'libellé en majuscule' $mod $type $rel $k $v
            }
            # research descriptions, recipe job strings
            if ($type -eq 'ResearchProjectDef' -and $field -eq 'description' -and $v -cmatch '^\p{L}+(?:er|ir|re)\b' -and
                $v -cnotmatch '^(?:Vous|Permet|Hiver|Fer|Laser|Cuir|Air|Super|Lumière|Poudre|Bière|Pierre|Matière|Guerre|Cuivre|Verre|Ancre|Sabre|Fibre|Titre|Plâtre|Arbre|Cadre)\b') {
                Add-Finding 'Descriptions de recherche' 'infinitif en tête (officiel : « Vous permet de… »)' $mod $type $rel $k $v
            }
            if ($type -eq 'ResearchProjectDef' -and $field -eq 'description' -and $v -cmatch '^Permet\b') { Add-Finding 'Descriptions de recherche' '« Permet de » en tête (officiel : « Vous permet de… »)' $mod $type $rel $k $v }
            if ($type -eq 'RecipeDef' -and $field -eq 'jobString' -and $v -match '^\S+(?:tion|age|ment) d') { Add-Finding 'jobString' 'nom (officiel : 3e personne « Fabrique… »)' $mod $type $rel $k $v }
            # install / remove operations: indefinite article, as in the official majority (08/12/2026)
            if ($type -eq 'RecipeDef' -and $field -match '^(?:label|description|jobString)$' -and $v -cmatch '^(?:[Ii]nstaller?|[Rr]etirer?) (?:le|la|les|l'')(?:\s|(?<=l'')\S)') {
                Add-Finding 'Article des opérations' 'article défini (officiel : « Installe un / Retire une… »)' $mod $type $rel $k $v
            }
            # gender
            if (($v -cmatch $pawnSym -or ($type -eq 'ThoughtDef' -and $field -eq 'description' -and $v -cmatch '\b(?:Je|je|J''|j'')')) -and
                $v -notmatch '_gender \?' -and $v -match $participle) {
                Add-Finding 'Accord au genre du colon' 'participe sans {X_gender ? …}' $mod $type $rel ($k -replace '\[\d+\]$', '') $v
            }
        }
        # PawnKind forms
        if ($type -eq 'PawnKindDef') {
            foreach ($k in @($vals.Keys)) {
                if ($k -notmatch '^(.*)\.label$') { continue }
                $b = $Matches[1]; $lab = $vals[$k]
                if ($lab -eq 'TODO') { continue }
                foreach ($s in 'labelPlural', 'labelMalePlural', 'labelFemalePlural') {
                    if ($vals["$b.$s"] -eq $lab -and $lab -notmatch '[sxz»"]$' -and $lab -cnotmatch '^\S*[A-Z0-9-]{2,}') {
                        Add-Finding 'Formes des PawnKind' 'pluriel identique au singulier' $mod $type $rel "$b.$s" $lab
                    }
                }
                if ($vals["$b.labelFemale"] -eq $lab) { Add-Finding 'Formes des PawnKind' 'féminin identique au masculin' $mod $type $rel "$b.labelFemale" $lab }
                # 24/12/2026: singular gendered form left in the plural ("thons"), and life stage forms: for an animal the game reads
                # lifeStages.N.labelMale/labelFemale before the kind's own form (GenLabel.BestKindLabel), so a copied stage label hides it
                foreach ($g in 'Male', 'Female') {
                    $form = $vals["$b.label$g"]
                    if ($form -and $form -ne $lab -and $form -eq $vals["$b.labelPlural"]) { Add-Finding 'Formes des PawnKind' 'singulier écrit au pluriel' $mod $type $rel "$b.label$g" $form }
                    if ($b -notmatch '^(.*)\.lifeStages\.[^.]+$') { continue }
                    $kind = $Matches[1]
                    foreach ($p in '', 'Plural') {
                        $st = $vals["$b.label$g$p"]; $kf = $vals["$kind.label$g$p"]
                        if ($st -and $kf -and $st -ne $kf -and $lab -eq $vals["$kind.label"] -and $st -eq $vals["$b.label$p"]) {
                            Add-Finding 'Formes des PawnKind' "forme de stade qui masque « $kf »" $mod $type $rel "$b.label$g$p" $st
                        }
                    }
                }
            }
        }
    }
    # word files (Strings\**\*.txt): broken encoding only, text before the "//" comment
    foreach ($fi in (Get-ChildItem $frDir -Recurse -File -Filter *.txt -ErrorAction SilentlyContinue)) {
        $rel = $fi.FullName.Substring($frDir.Length + 1)
        $n = 0
        foreach ($line in [IO.File]::ReadAllLines($fi.FullName, [Text.Encoding]::UTF8)) {
            $n++
            $w = ($line -split '//', 2)[0].Trim()
            if ($w -eq '' -or $w -eq 'TODO') { continue }
            if ($w -cmatch $mojibakeRx) { Add-Finding 'Encodage' (Get-MojibakeDetail $w) $mod 'Strings' $rel "ligne $n" $w }
        }
    }
    }
}

# ---------- English changed after the French was written (25/12/2026, Fray of the Fog: 17 texts left on the old English)
# The English in force when the current French appeared (git history of out) is compared with today's file; the check
# reads the working files, so it also works right after an extraction. History starts on 28/11/2026.
if ($onlyList.Count -or $AnglaisModifie) {
    Add-Type -TypeDefinition @'
using System; using System.Collections.Generic; using System.Diagnostics; using System.IO; using System.Text; using System.Text.RegularExpressions; using System.Threading;
public class StaleHit { public string Mod, File, Type, Key, OldEn, En, Fr; }
public static class StaleEnglish {
    class St { public string En0, Fr; }
    static readonly Regex Entry = new Regex(@"((?:<!--(?:(?!-->)[\s\S])*-->\s*)+)<([\w.\-]+)>([\s\S]*?)</\2>", RegexOptions.Compiled);
    static readonly Regex EnRx = new Regex(@"<!-- EN:((?:(?!-->)[\s\S])*)-->", RegexOptions.Compiled);
    static readonly Regex PathRx = new Regex(@"^([^_/][^/]*)/(Variantes/[^/]+/)?Languages/French/(?:DefInjected/([^/]+)|(Keyed))/.*\.xml$", RegexOptions.Compiled);
    static byte[] Git(string repo, string args, byte[] input) {
        var p = new Process(); p.StartInfo = new ProcessStartInfo("git", "-c safe.directory=* -C \"" + repo + "\" " + args) { UseShellExecute = false, RedirectStandardOutput = true, RedirectStandardInput = true, CreateNoWindow = true };
        p.Start();
        var w = new Thread(() => { try { if (input != null) p.StandardInput.BaseStream.Write(input, 0, input.Length); p.StandardInput.BaseStream.Close(); } catch (IOException) { } });
        w.Start();
        var ms = new MemoryStream(); p.StandardOutput.BaseStream.CopyTo(ms); p.WaitForExit(); w.Join();
        if (p.ExitCode != 0) throw new Exception("git " + args + " : code " + p.ExitCode);
        return ms.ToArray();
    }
    public static string Norm(string s) { var b = new StringBuilder(); foreach (char c in s) if (char.IsLetterOrDigit(c)) b.Append(char.ToLowerInvariant(c)); return b.ToString(); }
    static bool Foreign(string s) { foreach (char c in s) if ((c >= 0x400 && c <= 0x4FF) || (c >= 0x3040 && c <= 0x9FFF) || (c >= 0xAC00 && c <= 0xD7AF)) return true; return false; }
    static void Read(Dictionary<string, St> st, string path, string text, List<StaleHit> hits) {
        var pm = PathRx.Match(path); if (!pm.Success) return;
        string head = pm.Groups[1].Value + "|" + pm.Groups[2].Value + "|" + pm.Groups[3].Value + pm.Groups[4].Value + "|";
        foreach (Match m in Entry.Matches(text)) {
            var ens = EnRx.Matches(m.Groups[1].Value); if (ens.Count == 0) continue;
            string en = ens[ens.Count - 1].Groups[1].Value.Trim(), fr = m.Groups[3].Value.Trim(), key = head + m.Groups[2].Value; St o;
            if (!st.TryGetValue(key, out o) || o.Fr != fr) { st[key] = o = new St { En0 = en, Fr = fr }; }
            if (hits == null || fr == "" || fr.Contains("TODO") || m.Groups[1].Value.Contains("ATTENTION") || Foreign(o.En0) || Norm(o.En0) == Norm(en)) continue;
            hits.Add(new StaleHit { Mod = pm.Groups[1].Value.ToLowerInvariant(), File = path, Type = pm.Groups[3].Value + pm.Groups[4].Value, Key = m.Groups[2].Value, OldEn = o.En0, En = en, Fr = fr });
        }
    }
    public static List<StaleHit> Scan(string repo, string[] mods) {
        var utf = new UTF8Encoding(false); var st = new Dictionary<string, St>(); var hits = new List<StaleHit>();
        var set = new HashSet<string>(mods, StringComparer.OrdinalIgnoreCase);
        foreach (string c in utf.GetString(Git(repo, "log --reverse --format=%H", null)).Split(new[] { '\n' }, StringSplitOptions.RemoveEmptyEntries)) {
            var files = new List<string>();
            foreach (string f in utf.GetString(Git(repo, "diff-tree -r -z --root -m --no-commit-id --name-only --diff-filter=AM " + c, null)).Split('\0')) { var pm = PathRx.Match(f); if (pm.Success && set.Contains(pm.Groups[1].Value)) files.Add(f); }
            for (int s = 0; s < files.Count; s += 2000) {
                var part = files.GetRange(s, Math.Min(2000, files.Count - s)); var q = new StringBuilder(); foreach (string f in part) q.Append(c).Append(':').Append(f).Append('\n');
                byte[] buf = Git(repo, "cat-file --batch", utf.GetBytes(q.ToString())); int p = 0;
                foreach (string f in part) { int nl = Array.IndexOf(buf, (byte)10, p); string[] h = Encoding.ASCII.GetString(buf, p, nl - p).Split(' '); int n = int.Parse(h[h.Length - 1]); Read(st, f, utf.GetString(buf, nl + 1, n), null); p = nl + n + 2; }
            }
        }
        string root = Path.GetFullPath(repo).TrimEnd('\\');
        foreach (string mod in mods) { string d = Path.Combine(root, mod); if (!Directory.Exists(d)) continue;
            foreach (string f in Directory.GetFiles(d, "*.xml", SearchOption.AllDirectories)) Read(st, f.Substring(root.Length + 1).Replace('\\', '/'), File.ReadAllText(f, utf), hits); }
        return hits;
    }
}
'@
    $scanMods = @($mods | Where-Object { $m0 = $_.Name.ToLowerInvariant(); $f0 = $familyOf[$m0]; if ($onlyList.Count) { $onlyMods[$m0] -or ($f0 -and $onlyFams[$f0]) } else { $f0 -or $HorsPack } } | ForEach-Object { $_.Name })
    if ($scanMods.Count) {
        $md5 = [Security.Cryptography.MD5]::Create()
        foreach ($h in [StaleEnglish]::Scan($OutRoot, [string[]]$scanMods)) {
            $hash = ([BitConverter]::ToString($md5.ComputeHash([Text.Encoding]::UTF8.GetBytes([StaleEnglish]::Norm($h.En)))) -replace '-').Substring(0, 8)
            $i = 0; while ($i -lt $h.En.Length -and $i -lt $h.OldEn.Length -and $h.En[$i] -ceq $h.OldEn[$i]) { $i++ }
            $i = [Math]::Max(0, $i - 20); $cut = { param($s) if ($s.Length -gt $i + 90) { $s.Substring($i, 90) + '…' } elseif ($s.Length -gt $i) { $s.Substring($i) } else { '(fin)' } }
            Add-Finding 'Anglais modifié' ("avant « " + (& $cut $h.OldEn) + ' » ; maintenant « ' + (& $cut $h.En) + ' »') $h.Mod $h.Type ($h.File -replace '^[^/]+/(?:Languages/French/)?' -replace '/', '\') "$($h.Key) #$hash" $h.Fr
        }
    }
}

# ---------- consistency between mods: the translation used by most mods (at least 2) wins; the others are reported.
# A tie, or a group where no translation is shared by 2 mods, is left out (no reference to follow).
foreach ($ck in $cons.Keys) {
    $grp = $cons[$ck]
    $byN = @($grp | Group-Object n | ForEach-Object { [pscustomobject]@{ n = $_.Name; mods = @($_.Group | ForEach-Object { $_.mod } | Select-Object -Unique); items = $_.Group } } |
        Sort-Object { $_.mods.Count } -Descending)
    if ($byN.Count -lt 2) { continue }
    if ($byN[0].mods.Count -lt 2 -or $byN[0].mods.Count -eq $byN[1].mods.Count) {
        $en = $ck.Substring($ck.LastIndexOf('|') + 1)
        $allMods = @($grp | ForEach-Object { $_.mod } | Select-Object -Unique)
        if ($allMods.Count -lt 2) { continue }
        $variants = ($byN | ForEach-Object { '« ' + $_.items[0].v + ' » (' + ($_.mods -join ', ') + ')' }) -join ' / '
        foreach ($it in $grp) { Add-Finding 'Cohérence entre mods, sans majorité' ("« $en » : $variants") $it.mod $it.type $it.rel $it.k $it.v }
        continue
    }
    $ref = $byN[0].items[0].v; $en = $ck.Substring($ck.LastIndexOf('|') + 1)
    foreach ($o in $byN[1..($byN.Count - 1)]) {
        foreach ($it in $o.items) {
            if ($byN[0].mods -contains $it.mod) { continue }   # the mod also has the common wording: two senses in one mod
            Add-Finding 'Cohérence entre mods' ("« $en » traduit « $ref » dans $($byN[0].mods.Count) mods") $it.mod $it.type $it.rel $it.k $it.v
        }
    }
}

# ---------- official terms inside sentences: counts of the whole pack, then the texts that depart from them
if (-not $onlyList.Count) {
    $offUse.Keys | Sort-Object | ForEach-Object { [pscustomobject]@{ anglais = $_; francais = [OffTerms]::French[$_]; emplois = $offUse[$_][0]; ecarts = $offUse[$_][1] } } |
        Export-Csv $offTermFile -Delimiter ';' -Encoding UTF8 -NoTypeInformation
}
if (Test-Path $offTermFile) {
    $offOk = @{}
    foreach ($r in (Import-Csv $offTermFile -Delimiter ';' -Encoding UTF8)) { if ([int]$r.emplois -ge 3 -and [int]$r.ecarts -le 0.4 * [int]$r.emplois) { $offOk[$r.anglais] = $r } }
    foreach ($o in $offMiss) { if ($offOk[$o.t]) { Add-Finding 'Officiel dans une phrase' ("« $($o.t) » → « $($offOk[$o.t].francais) »") $o.mod $o.type $o.rel $o.k $o.v } }
} else { Write-Warning 'Inventaire\Termes_officiels_phrases.csv absent : lancer un relevé complet.' }

# ---------- output
$dir = Split-Path $Csv -Parent
if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
$findings | Export-Csv $Csv -Delimiter ';' -Encoding UTF8 -NoTypeInformation
Write-Host ("Mods relevés : {0}, entrées traduites lues : {1}" -f $nMods, $nEntries)
if ($nSkipped) { "Mods hors du pack non relevés : $nSkipped (-HorsPack pour les lire)" }
Write-Host ("Cas gardés (Dette_gardes.csv) ignorés : {0}" -f $keptCount)
if ($unscoped.Count) { Write-Host ("Glossaire : mods de la colonne « mods » introuvables dans Families.json (lignes non contrôlées) : {0}" -f (($unscoped.Keys | Sort-Object) -join ', ')) }
if (-not $onlyList.Count -and $HorsPack) { $unused = @($kept.Keys | Where-Object { -not $keptSeen[$_] }).Count; if ($unused) { Write-Host ("Entrées de Dette_gardes.csv plus relevées (texte corrigé ou règle changée, à retirer) : {0}" -f $unused) } }
if ($findings.Count -eq 0) { Write-Host 'Aucun écart relevé.' }
else {
    $findings | Group-Object point, { if ($_.point -in 'Anglais modifié', 'Majuscules de l''interface') { '' } else { $_.detail } } | Sort-Object Count -Descending |
        ForEach-Object { Write-Host ("{0,6}  {1}" -f $_.Count, $_.Name) }
    Write-Host "Détail : $Csv"
}

if ($PruneKept -and -not $HorsPack) { Write-Warning '-PruneKept ignoré sans -HorsPack (les cas gardés des mods hors du pack seraient retirés).' }
elseif ($PruneKept) {
    if ($onlyList.Count) { Write-Warning '-PruneKept ignoré avec -Only (il faut un relevé complet).' }
    else {
        # keep the raw lines (no BOM, minimal quoting, CRLF) so the diff only shows the removed rows
        $raw = [IO.File]::ReadAllLines($keptFile, [Text.Encoding]::UTF8)
        $keepLines = New-Object System.Collections.Generic.List[string]; $gone = New-Object System.Collections.Generic.List[string]
        $keepLines.Add($raw[0]); $gone.Add($raw[0]); $hdr = @(($raw[0] -split ';') -replace '^"|"$', '')
        foreach ($line in ($raw | Select-Object -Skip 1)) {
            if (-not $line.Trim()) { continue }
            $r = @(ConvertFrom-Csv -InputObject $line -Delimiter ';' -Header $hdr)[0]
            if ($keptSeen["$($r.point)|$($r.packageId.ToLowerInvariant())|$($r.cle)"]) { $keepLines.Add($line) } else { $gone.Add($line) }
        }
        $hadBom = ([IO.File]::ReadAllBytes($keptFile) | Select-Object -First 1) -eq 0xEF
        [IO.File]::WriteAllText($keptFile, (($keepLines -join "`r`n") + "`r`n"), (New-Object Text.UTF8Encoding $hadBom))
        $goneFile = Join-Path $root 'Inventaire\work\Dette_gardes_retirees.csv'
        [IO.File]::WriteAllText($goneFile, (($gone -join "`r`n") + "`r`n"), (New-Object Text.UTF8Encoding $true))
        Write-Host ("Dette_gardes.csv : {0} entrées retirées (liste : {1}), {2} gardées" -f ($gone.Count - 1), $goneFile, ($keepLines.Count - 1))
    }
}

if ($AddToKept -and $findings.Count) {
    $new = $findings | Where-Object { $_.garde -ne 'oui' } | Sort-Object point, packageId, cle -Unique |
        Select-Object point, @{ n = 'decision'; e = { $KeptReason } }, packageId, type, cle, valeur
    if (Test-Path $keptFile) {
        $lines = $new | ConvertTo-Csv -Delimiter ';' -NoTypeInformation | Select-Object -Skip 1
        [IO.File]::AppendAllText($keptFile, (($lines -join "`r`n") + "`r`n"), (New-Object Text.UTF8Encoding $false))
    } else { $new | Export-Csv $keptFile -Delimiter ';' -Encoding UTF8 -NoTypeInformation }
    Write-Host ("Ajoutés à Dette_gardes.csv : {0}" -f @($new).Count)
}
