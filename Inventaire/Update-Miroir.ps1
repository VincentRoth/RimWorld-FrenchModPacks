<#
.SYNOPSIS
    Miroir des mods du Workshop (D:\Jeux\Rimworld\Miroir) : télécharge par SteamCMD, sans abonnement, les traductions
    tierces, les mods du pack non abonnés, leurs dépendances et les remplaçants désignés par Use This Instead.
.DESCRIPTION
    Source de repli pour l'extracteur, l'inventaire et les scripts du pack : un mod abonné au workshop l'emporte toujours,
    le miroir ne sert que pour ce qui n'est pas abonné. Le jeu et Steam ne voient pas le miroir (hors Mods\ et du workshop).

    Liste voulue (colonne raison de Miroir\miroir.csv) :
      - collection : articles de la collection Steam « Traduction FR et mods associés » (3854907128 depuis le 19/12/2026, ancienne 3531953353 ; API publique) ;
      - megapack   : Qux (2789325791) et Bobi (3848098956) ;
      - tierce     : traductions tierces relevées par l'inventaire (Traductions_tierces_cibles.csv) ;
      - connue     : traductions françaises connues, même dépassées (Inventaire\Traductions_fr_connues.csv, registre cumulatif :
                     chaque passage y ajoute les megapacks, les traductions tierces et les articles de la collection dont le
                     titre désigne une traduction française ; aucune ligne n'en est retirée automatiquement) ;
                     colonne cibles = non (traductions trouvées par Find-TraductionsFr.ps1) : la traduction seule, sans le mod
                     qu'elle vise ni ses autres dépendances (raison « connue sans cible ») ;
      - famille    : mods de Families.json (ID de WorkshopIds.json, ou Collections\Ajustements.csv « id ») ;
      - dependance : dépendances déclarées (About.xml, modDependencies et modDependenciesByVersion), récursif ;
      - remplacant : remplaçant Use This Instead (replacements.json) d'un mod voulu ;
      - liste      : ajout manuel (Miroir\ajouts.csv : id;raison).
    Exclusions : Miroir\exclus.csv (id;titre;remplacePar;titreRemplacant;raison;date), mods délaissés dont une version plus à jour
    est présente (décision de l'utilisateur) ; jamais voulus, leur remplaçant (remplacePar) l'est à leur place.
    Une entrée reste voulue tant qu'une de ses raisons tient (les raisons sont recalculées à chaque passage).
    Un article déjà présent au workshop (abonné) n'est pas téléchargé ; une dépendance satisfaite par un packageId
    présent (workshop, Mods\ du jeu ou miroir) non plus.

    Téléchargement : SteamCMD (Miroir\steamcmd), connexion anonyme, par lots ; un article est retéléchargé quand sa
    date de mise à jour Steam est plus récente que celle du miroir (Miroir\mods\steamapps\workshop\appworkshop_294100.acf).
    Contenu : Miroir\mods\steamapps\workshop\content\294100\<id>.
    Écrit Miroir\miroir.csv (état) et Miroir\a_retirer.csv (articles du miroir qui ne sont plus voulus, ou désormais
    abonnés). Rien n'est supprimé sans -Prune -Apply (déplacement dans Miroir\_corbeille\<date>, accord de l'utilisateur).
.PARAMETER WhatIf
    Liste et tailles seulement (API Steam), aucun téléchargement.
.PARAMETER Only
    IDs Workshop à traiter seulement (virgules), en plus de leurs dépendances.
.PARAMETER NoFamilies
    N'ajoute pas les mods de Families.json (passage plus court).
.PARAMETER BatchSize
    Articles par lancement de SteamCMD (25 par défaut).
.PARAMETER Prune
    Avec -Apply : déplace les articles de a_retirer.csv dans Miroir\_corbeille\<date>. Sans -Apply : liste seulement.
.EXAMPLE
    .\Inventaire\Update-Miroir.ps1 -WhatIf
.EXAMPLE
    .\Inventaire\Update-Miroir.ps1
#>
[CmdletBinding()]
param([switch]$WhatIf, [string]$Only, [switch]$NoFamilies, [int]$BatchSize = 25, [int]$MaxRetry = 2, [switch]$Prune, [switch]$Apply,
      [string]$Root = 'D:\Jeux\Rimworld\Miroir')
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot; $pack = Split-Path -Parent $here
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$gameMods = 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld\Mods'
$steamcmd = Join-Path $Root 'steamcmd\steamcmd.exe'
$installDir = Join-Path $Root 'mods'
$content = Join-Path $installDir 'steamapps\workshop\content\294100'
$acf = Join-Path $installDir 'steamapps\workshop\appworkshop_294100.acf'
$logDir = Join-Path $Root '_journaux'
$collectionId = '3854907128'
$megapacks = @('2789325791', '3848098956')
$known = Join-Path $here 'Traductions_fr_connues.csv'
$frTitle = '(?i)\[\s*fr\s*\]|\(\s*fr\s*\)|\bfr\b|fran[cç]ais|french|traduction'
New-Item -ItemType Directory -Force $Root, $logDir | Out-Null
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# ---------- index des mods présents (packageId -> où) ----------
function Read-About([string]$dir) {
    $f = Join-Path $dir 'About\About.xml'; if (-not (Test-Path -LiteralPath $f)) { return $null }
    try { [xml]$x = Get-Content -LiteralPath $f -Raw -Encoding UTF8 } catch { return $null }
    $m = $x.ModMetaData; if (-not $m) { return $null }
    $deps = New-Object System.Collections.Generic.List[object]
    $lists = @($m.modDependencies)
    if ($m.modDependenciesByVersion) { foreach ($v in $m.modDependenciesByVersion.ChildNodes) { if ($v.NodeType -eq 'Element') { $lists += $v } } }
    foreach ($l in $lists) { if (-not $l) { continue }; foreach ($li in @($l.ChildNodes | Where-Object { $_.NodeType -eq 'Element' -and $_.Name -eq 'li' })) {
        $pid_ = ([string]$li.packageId).Trim().ToLowerInvariant() -replace '_steam$', ''
        $url = [string]$li.steamWorkshopUrl
        $wid = if ($url -match '(\d{6,})') { $Matches[1] } else { '' }
        if ($pid_) { $deps.Add([pscustomobject]@{ pid = $pid_; wid = $wid; nom = ([string]$li.displayName).Trim() }) } } }
    [pscustomobject]@{ pid = ([string]$m.packageId).Trim().ToLowerInvariant() -replace '_steam$', ''; nom = ([string]$m.name).Trim(); deps = $deps.ToArray() }
}
$present = @{}   # packageId -> 'workshop' | 'local' | 'miroir'
$aboutOf = @{}   # id workshop/miroir -> About
$mirrorIdOf = @{}   # packageId -> id du miroir (une dépendance fournie par le miroir reste voulue)
foreach ($pair in @(@($ws, 'workshop'), @($gameMods, 'local'), @($content, 'miroir'))) {
    if (-not (Test-Path $pair[0])) { continue }
    foreach ($d in Get-ChildItem $pair[0] -Directory) {
        $a = Read-About $d.FullName; if (-not $a) { continue }
        if ($pair[1] -ne 'local') { $aboutOf["$($pair[1])|$($d.Name)"] = $a }
        if ($a.pid -and -not $present[$a.pid]) { $present[$a.pid] = $pair[1] }
        if ($pair[1] -eq 'miroir' -and $a.pid -and -not $mirrorIdOf[$a.pid]) { $mirrorIdOf[$a.pid] = $d.Name }
    }
}
$subscribed = @{}; if (Test-Path $ws) { Get-ChildItem $ws -Directory | ForEach-Object { $subscribed[$_.Name] = $true } }
function About-Of([string]$id) { if ($aboutOf["workshop|$id"]) { $aboutOf["workshop|$id"] } else { $aboutOf["miroir|$id"] } }

# ---------- API Steam publique (sans clé) ----------
function Invoke-Steam([string]$method, [hashtable]$body) {
    for ($i = 0; $i -lt 3; $i++) {
        try { return Invoke-RestMethod -Method Post -Uri "https://api.steampowered.com/ISteamRemoteStorage/$method/v1/" -Body $body -TimeoutSec 60 }
        catch { Start-Sleep -Seconds (5 * ($i + 1)) }
    }
    throw "API Steam injoignable ($method)"
}
$details = @{}
function Get-Details([string[]]$ids) {
    $todo = @($ids | Where-Object { $_ -and -not $details.ContainsKey($_) } | Select-Object -Unique)
    for ($i = 0; $i -lt $todo.Count; $i += 100) {
        $chunk = $todo[$i..([Math]::Min($i + 99, $todo.Count - 1))]
        $b = @{ itemcount = $chunk.Count }; for ($j = 0; $j -lt $chunk.Count; $j++) { $b["publishedfileids[$j]"] = $chunk[$j] }
        $r = Invoke-Steam 'GetPublishedFileDetails' $b
        foreach ($d in $r.response.publishedfiledetails) { $details[[string]$d.publishedfileid] = $d }
    }
}

# ---------- liste voulue ----------
$want = [ordered]@{}   # id -> HashSet raisons
$excl = @{}   # id délaissé -> id du remplaçant (Miroir\exclus.csv)
$exclFile = Join-Path $Root 'exclus.csv'
if (Test-Path $exclFile) { Import-Csv $exclFile -Delimiter ';' -Encoding UTF8 | ForEach-Object { $excl[$_.id] = [string]$_.remplacePar } }
function Want([string]$id, [string]$why) {
    if (-not ($id -match '^\d{6,}$')) { return }
    if ($excl.ContainsKey($id)) { if ($excl[$id] -and -not $excl.ContainsKey($excl[$id])) { Want $excl[$id] "remplacant de $id (exclu)" }; return }
    if (-not $want.Contains($id)) { $want[$id] = New-Object System.Collections.Generic.HashSet[string] }
    [void]$want[$id].Add($why)
}
$wsIds = @{}; (Get-Content (Join-Path $pack 'WorkshopIds.json') -Raw -Encoding UTF8 | ConvertFrom-Json).PSObject.Properties | ForEach-Object { $wsIds[$_.Name.ToLowerInvariant()] = "$($_.Value)" }
$adj = Join-Path $pack 'Collections\Ajustements.csv'
if (Test-Path $adj) { Import-Csv $adj -Delimiter ';' -Encoding UTF8 | Where-Object { $_.action -eq 'id' } | ForEach-Object { $wsIds[$_.packageId.ToLowerInvariant()] = $_.workshopId } }
$inv = @{}; Import-Csv (Join-Path $here 'work\inventory.csv') -Delimiter ';' -Encoding UTF8 | ForEach-Object { if ($_.source -eq 'workshop' -and -not $inv[$_.packageId.ToLowerInvariant()]) { $inv[$_.packageId.ToLowerInvariant()] = $_.dossier } }
function Id-Of([string]$pid_) { $k = $pid_.ToLowerInvariant(); if ($inv[$k]) { $inv[$k] } elseif ($wsIds[$k]) { $wsIds[$k] } else { '' } }

if ($Only) { foreach ($i in $Only -split ',') { Want $i.Trim() 'liste' } }
else {
    # Collection : liste décidée par la revue (collection_TraductionFR.js, EXPECTED) si elle existe, sinon l'état sur Steam.
    $c = Invoke-Steam 'GetCollectionDetails' @{ collectioncount = 1; 'publishedfileids[0]' = $collectionId }
    $children = @($c.response.collectiondetails[0].children)
    $subColl = @{}; foreach ($ch in $children) { if ([int]$ch.filetype -ne 0) { $subColl[[string]$ch.publishedfileid] = $true } }
    $jsColl = Join-Path $pack 'Collections\Traduction_FR_et_mods_associes\collection_TraductionFR.js'
    if (Test-Path $jsColl) {
        foreach ($mm in [regex]::Matches((Get-Content $jsColl -Raw -Encoding UTF8), '\["(\d+)", "')) { $id = $mm.Groups[1].Value; if (-not $subColl[$id]) { Want $id 'collection' } }
    } else { foreach ($ch in $children) { if ([int]$ch.filetype -eq 0) { Want ([string]$ch.publishedfileid) 'collection' } } }
    foreach ($m in $megapacks) { Want $m 'megapack' }
    if (Test-Path $known) { Import-Csv $known -Delimiter ';' -Encoding UTF8 | ForEach-Object { Want $_.id $(if ($_.cibles -eq 'non') { 'connue sans cible' } else { 'connue' }) } }
    $tt = Join-Path $here 'Traductions_tierces_cibles.csv'
    if (Test-Path $tt) { Import-Csv $tt -Delimiter ';' -Encoding UTF8 | ForEach-Object { $id = Id-Of $_.packageId; if ($id) { Want $id 'tierce' } } }
    if (-not $NoFamilies) {
        foreach ($f in (Get-Content (Join-Path $pack 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json)) {
            foreach ($m in $f.mods) { $k = ([string]$m.packageId).ToLowerInvariant(); if ($present[$k] -and $present[$k] -ne 'miroir') { continue }; $id = Id-Of $k; if ($id) { Want $id 'famille' } } }
    }
    $man = Join-Path $Root 'ajouts.csv'
    if (Test-Path $man) { Import-Csv $man -Delimiter ';' -Encoding UTF8 | ForEach-Object { Want $_.id ("liste" + $(if ($_.raison) { " ($($_.raison))" })) } }
    # mods déjà au miroir et encore voulus par une entrée précédente : recalculé ; ceux qui n'ont plus de raison vont dans a_retirer.csv
}

# remplaçants Use This Instead
$uti = @{}
$utiFile = @(@(Join-Path $ws '3396308787\replacements.json'), @(Join-Path $content '3396308787\replacements.json')) | Where-Object { Test-Path $_ } | Select-Object -First 1
if ($utiFile) { foreach ($r in (Get-Content $utiFile -Raw -Encoding UTF8 | ConvertFrom-Json)) { if ($r.oldWorkshopId -and $r.newWorkshopId) { $uti[[string]$r.oldWorkshopId] = [string]$r.newWorkshopId } } }

# ---------- téléchargement ----------
function Read-Acf { $t = @{}; if (Test-Path $acf) { $cur = $null; $inItems = $false
    foreach ($l in Get-Content $acf) { if ($l -match '"WorkshopItemsInstalled"') { $inItems = $true } elseif ($l -match '"WorkshopItemDetails"') { $inItems = $false }
        if (-not $inItems) { continue }
        if ($l -match '^\s*"(\d+)"\s*$') { $cur = $Matches[1] } elseif ($cur -and $l -match '"timeupdated"\s+"(\d+)"') { $t[$cur] = [long]$Matches[1] } } }; $t }
# Retire du manifeste de SteamCMD les articles sans dossier (déplacés ou supprimés) : un article inscrit dont les fichiers
# manquent fait échouer les téléchargements (« Missing game files », 22/12/2026). Copie du manifeste dans _journaux.
function Repair-Acf {
    if (-not (Test-Path $acf)) { return }
    $nl = [string][char]10; $out = New-Object System.Collections.Generic.List[string]; $removed = @{}; $skip = $false; $lines = [IO.File]::ReadAllText($acf) -split '\r?\n'
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if (-not $skip -and $lines[$i] -match '^\t\t"(\d+)"\s*$' -and -not (Test-Path -LiteralPath (Join-Path $content $Matches[1]))) { $removed[$Matches[1]] = $true; $skip = $true }
        if (-not $skip) { $out.Add($lines[$i]) } elseif ($lines[$i] -match '^\t\t\}\s*$') { $skip = $false }
    }
    if ($skip) { Write-Warning 'Manifeste SteamCMD de forme inattendue : laissé tel quel.'; return }
    if ($removed.Count) {
        Copy-Item $acf (Join-Path $logDir ("{0:yyyyMMdd-HHmmss}_appworkshop_294100.acf" -f (Get-Date)))
        [IO.File]::WriteAllText($acf, ($out -join $nl), (New-Object Text.UTF8Encoding($false)))
    }
    Write-Host "Manifeste SteamCMD : $($removed.Count) article(s) sans dossier retiré(s)"
}
function Invoke-Download([string[]]$ids) {
    $ok = @(); $left = @($ids)
    for ($try = 0; $try -le $MaxRetry -and $left.Count; $try++) {
        $size = if ($try -eq 0) { $BatchSize } else { [Math]::Max(1, [int]($BatchSize / (2 * $try))) }
        $failed = @()
        for ($i = 0; $i -lt $left.Count; $i += $size) {
            $chunk = $left[$i..([Math]::Min($i + $size - 1, $left.Count - 1))]
            $log = Join-Path $logDir ("{0:yyyyMMdd-HHmmss}_{1}.log" -f (Get-Date), $chunk[0])
            $args_ = @('+force_install_dir', "`"$installDir`"", '+login', 'anonymous') + @($chunk | ForEach-Object { '+workshop_download_item', '294100', $_ }) + @('+quit')
            $p = Start-Process $steamcmd -ArgumentList $args_ -RedirectStandardOutput $log -RedirectStandardError "$log.err" -WindowStyle Hidden -PassThru
            while (-not $p.HasExited) { Start-Sleep -Seconds 2 }
            $txt = Get-Content $log -Raw -ErrorAction SilentlyContinue
            foreach ($id in $chunk) { if ($txt -match "Success\. Downloaded item $id ") { $ok += $id } else { $failed += $id } }
            Write-Host ("  lot {0}/{1} : {2} réussis" -f ([int]($i / $size) + 1), [Math]::Ceiling($left.Count / $size), @($chunk | Where-Object { $ok -contains $_ }).Count)
        }
        $left = $failed
    }
    [pscustomobject]@{ ok = $ok; failed = $left }
}

# boucle : détails, dépendances et remplaçants, téléchargement, jusqu'à stabilité
$local = Read-Acf
$downloaded = @{}; $failedAll = @{}; $round = 0
do {
    $round++
    Get-Details @($want.Keys)
    $before = $want.Count
    foreach ($id in @($want.Keys)) {
        if (-not @($want[$id] | Where-Object { $_ -ne 'connue sans cible' }).Count) { continue }   # traduction trouvée par recherche : sans le mod visé
        if ($uti[$id]) { Want $uti[$id] "remplacant de $id" }
        $a = About-Of $id; if (-not $a) { continue }
        foreach ($d in $a.deps) {
            if ($d.pid -like 'ludeon.*' -or ($present[$d.pid] -and $present[$d.pid] -ne 'miroir')) { continue }
            $did = if ($present[$d.pid] -eq 'miroir') { $mirrorIdOf[$d.pid] } elseif ($d.wid) { $d.wid } else { Id-Of $d.pid }
            if ($did) { Want $did "dependance de $id" }
        }
    }
    Get-Details @($want.Keys)
    $need = @(foreach ($id in $want.Keys) {
        if ($subscribed[$id]) { continue }
        $d = $details[$id]; if (-not $d -or [int]$d.result -ne 1 -or [string]$d.consumer_app_id -ne '294100') { continue }
        if ($downloaded[$id] -or $failedAll[$id]) { continue }
        if (-not (Test-Path (Join-Path $content $id)) -or -not $local[$id] -or [long]$d.time_updated -gt $local[$id]) { $id } })
    if ($WhatIf -or -not $need.Count) { break }
    if (-not (Test-Path $steamcmd)) { throw "SteamCMD introuvable : $steamcmd" }
    $mo = ($need | ForEach-Object { [long]$details[$_].file_size } | Measure-Object -Sum).Sum / 1MB
    Write-Host ("Passage {0} : {1} article(s) à télécharger ({2:N0} Mo)" -f $round, $need.Count, $mo)
    $r = Invoke-Download $need
    foreach ($id in $r.ok) { $downloaded[$id] = $true; $a = Read-About (Join-Path $content $id); if ($a) { $aboutOf["miroir|$id"] = $a; if (-not $present[$a.pid]) { $present[$a.pid] = 'miroir' ; $mirrorIdOf[$a.pid] = $id } } }
    foreach ($id in $r.failed) { $failedAll[$id] = $true }
    $local = Read-Acf
} while ($want.Count -gt $before -or $need.Count)

# registre des traductions françaises connues : ajouts (megapacks, tierces, collection au titre français), titres manquants
if (-not $Only) {
    $reg = [ordered]@{}
    if (Test-Path $known) { foreach ($r in Import-Csv $known -Delimiter ';' -Encoding UTF8) { $reg[$r.id] = $r } }
    foreach ($r in $reg.Values) { if (-not $r.PSObject.Properties['cibles']) { $r | Add-Member cibles 'oui' } }
    $n0 = $reg.Count
    foreach ($id in @($want.Keys)) {
        $why = @($want[$id]); $d = $details[$id]
        $isTr = ($why -contains 'megapack') -or ($why -contains 'tierce') -or (($why -contains 'collection') -and $d.title -and $d.title -match $frTitle)
        if ($isTr -and -not $reg.Contains($id)) { $reg[$id] = [pscustomobject][ordered]@{ id = $id; titre = [string]$d.title; source = (($why | Where-Object { $_ -in 'megapack', 'tierce', 'collection' }) -join ', '); ajoutee = (Get-Date).ToString('dd/MM/yyyy'); cibles = 'oui' } }
        elseif ($reg.Contains($id) -and -not $reg[$id].titre -and $d.title) { $reg[$id].titre = [string]$d.title }
    }
    $reg.Values | Select-Object id, titre, source, ajoutee, cibles | Export-Csv $known -Delimiter ';' -NoTypeInformation -Encoding UTF8
    if ($reg.Count -gt $n0) { Write-Host "Traductions_fr_connues.csv : $($reg.Count - $n0) traduction(s) ajoutée(s), $($reg.Count) en tout" }
}

# ---------- état ----------
$rows = foreach ($id in $want.Keys) {
    $d = $details[$id]; $a = About-Of $id
    $etat = if ($subscribed[$id]) { 'abonné' } elseif (-not $d -or [int]$d.result -ne 1) { 'indisponible sur Steam' } elseif ([string]$d.consumer_app_id -ne '294100') { 'pas un mod RimWorld' }
            elseif ($failedAll[$id]) { 'échec' } elseif ($downloaded[$id]) { 'téléchargé' } elseif (Test-Path (Join-Path $content $id)) { 'à jour' } else { 'à télécharger' }
    [pscustomobject][ordered]@{ id = $id; titre = $(if ($d.title) { $d.title } elseif ($a) { $a.nom } else { '' }); packageId = $(if ($a) { $a.pid } else { '' })
        raison = (@($want[$id]) | Sort-Object) -join ' | '; etat = $etat; tailleMo = $(if ($d.file_size) { [Math]::Round([long]$d.file_size / 1MB, 1) } else { '' })
        majSteam = $(if ($d.time_updated) { [DateTimeOffset]::FromUnixTimeSeconds([long]$d.time_updated).LocalDateTime.ToString('dd/MM/yyyy') } else { '' }) }
}
if (-not $Only) {
    $rows | Export-Csv (Join-Path $Root 'miroir.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
    $extra = @(if (Test-Path $content) { Get-ChildItem $content -Directory | Where-Object { -not $want.Contains($_.Name) -or $subscribed[$_.Name] } |
        ForEach-Object { $a = Read-About $_.FullName; [pscustomobject]@{ id = $_.Name; titre = $(if ($a) { $a.nom }); raison = $(if ($subscribed[$_.Name]) { 'abonné au workshop' } else { 'plus voulu' }) } } })
    $extra | Export-Csv (Join-Path $Root 'a_retirer.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
    if ($extra.Count) { Write-Host "$($extra.Count) article(s) du miroir ne sont plus voulus ou sont abonnés : a_retirer.csv" }
    if ($Prune) {
        if (-not $Apply) { Write-Host 'Prune : liste seulement (ajouter -Apply, après accord de l''utilisateur).' }
        else { $bin = Join-Path $Root ("_corbeille\{0:yyyy-MM-dd_HHmm}" -f (Get-Date)); New-Item -ItemType Directory -Force $bin | Out-Null
               foreach ($e in $extra) { Move-Item (Join-Path $content $e.id) (Join-Path $bin $e.id) }; Repair-Acf; Write-Host "$($extra.Count) article(s) déplacés dans $bin" }
    }
}
$rows | Group-Object etat | Sort-Object Name | ForEach-Object { '{0,-24} {1,5}' -f $_.Name, $_.Count }
$tot = ($rows | Where-Object { $_.etat -in 'à télécharger', 'téléchargé', 'à jour', 'échec' } | ForEach-Object { [double]$_.tailleMo } | Measure-Object -Sum).Sum
'Miroir (hors abonnés) : {0:N0} Mo' -f $tot
if ($failedAll.Count) { Write-Warning ("Échecs : " + (($failedAll.Keys) -join ', ') + " (journaux : $logDir)") }
