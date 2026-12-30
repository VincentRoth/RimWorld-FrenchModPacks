<#
.SYNOPSIS
    Recherche des traductions françaises publiées sur le Workshop RimWorld, pour le registre
    Traductions_fr_connues.csv (miroir SteamCMD, Update-Miroir.ps1).
.DESCRIPTION
    Deux sources, en lecture seule :
      - la base publique de RimSort (github.com/RimSort/Steam-Workshop-Database, steamDB.json : tous les articles du
        Workshop avec nom Steam, tags et articles requis), copiée dans work\rimsort\steamDB.json (retéléchargée si elle a
        plus de -DbMaxDays jours) ;
      - les pages publiques de recherche du Workshop, triées par date, pour les articles publiés depuis la base RimSort
        (tag Translation, et recherches « traduction », « français », « french » ; arrêt une fois sous la date de la base
        moins 30 jours ; -Full : toutes les pages). Cache des pages dans work\traductions_fr\cache.
    Puis l'API publique GetPublishedFileDetails (titres et tags actuels, articles retirés).

    Classement sur le titre (pas de description dans ces sources) :
      - sure     : tag Translation et « FR », « French », « français »… dans le titre ; sans le tag : « traduction »,
                   « traduit », « [FR] », « (Français) », « French translation », hors scénarios et titres multilingues ;
      - douteuse : le reste (« French Police », voix « French Female », « Artillerie Française », « VF - » de Vehicle
                   Framework, scénarios en français, mods multilingues [EN/FR/…]), à relire ; -Ajouter pour en retenir ;
    Écrit work\traductions_fr\candidats.csv (id;titre;classement;source;etat;tags;cibles;majSteam) et ajoute les
    traductions sûres et disponibles à Traductions_fr_connues.csv (source « recherche RimSort » ou « recherche
    Workshop », cibles = non : Update-Miroir.ps1 télécharge la traduction sans le mod visé). -Ajouter 'id1,id2' ajoute
    des douteuses relues. -WhatIf : candidats.csv seulement.
.EXAMPLE
    .\Inventaire\Find-TraductionsFr.ps1 -WhatIf
.EXAMPLE
    .\Inventaire\Find-TraductionsFr.ps1 -Ajouter '3309624944'
#>
[CmdletBinding()]
param([switch]$WhatIf, [switch]$Full, [switch]$NoWeb, [int]$DbMaxDays = 7, [int]$MaxPages = 60, [string]$Ajouter)
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$here = $PSScriptRoot
$work = Join-Path $here 'work\traductions_fr'; $cache = Join-Path $work 'cache'
New-Item -ItemType Directory -Force $work, $cache | Out-Null
$known = Join-Path $here 'Traductions_fr_connues.csv'
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$utf8 = New-Object Text.UTF8Encoding $false
$today = (Get-Date).ToString('dd/MM/yyyy')

# registre
$reg = [ordered]@{}
if (Test-Path $known) { foreach ($r in Import-Csv $known -Delimiter ';' -Encoding UTF8) { if (-not $r.PSObject.Properties['cibles']) { $r | Add-Member cibles 'oui' }; if (-not $r.cibles) { $r.cibles = 'oui' }; $reg[$r.id] = $r } }
function Save-Reg { $reg.Values | Select-Object id, titre, source, ajoutee, cibles | Export-Csv $known -Delimiter ';' -NoTypeInformation -Encoding UTF8 }

function Invoke-Details([string[]]$ids) {
    $out = @{}
    for ($i = 0; $i -lt $ids.Count; $i += 100) {
        $chunk = $ids[$i..([Math]::Min($i + 99, $ids.Count - 1))]
        $b = @{ itemcount = $chunk.Count }; for ($k = 0; $k -lt $chunk.Count; $k++) { $b["publishedfileids[$k]"] = $chunk[$k] }
        $r = Invoke-RestMethod 'https://api.steampowered.com/ISteamRemoteStorage/GetPublishedFileDetails/v1/' -Method Post -Body $b
        foreach ($d in $r.response.publishedfiledetails) { $out[[string]$d.publishedfileid] = $d }
    }
    $out
}

if ($Ajouter) {
    $ids = @($Ajouter -split '[,\s]+' | Where-Object { $_ -match '^\d{6,}$' })
    $det = Invoke-Details $ids
    foreach ($id in $ids) {
        if ($reg.Contains($id)) { Write-Host "$id : déjà au registre"; continue }
        $reg[$id] = [pscustomobject][ordered]@{ id = $id; titre = [string]$det[$id].title; source = 'recherche relue'; ajoutee = $today; cibles = 'non' }
        Write-Host "$id : ajouté ($($det[$id].title))"
    }
    if (-not $WhatIf) { Save-Reg }
    return
}

$strong = '(?i)traduction|traduit|[\[\(\{]\s*(fr|fran[cç]ais|french)\s*[\]\)\}]|french\s+(translation|locali[sz]ation)'
$weak = '(?i)\bfr\b|french|fran[cç]ais'
function Get-Class([string]$title, [string[]]$tags) {
    # sans le tag Translation, un scénario ou un titre multilingue ([EN/ES/…/FR]) n'est pas une traduction : à relire
    $isTr = $tags -contains 'Translation'
    if ($title -notmatch $weak -and $title -notmatch $strong) { return '' }
    if ($isTr) { return 'sure' }
    if ($title -match $strong -and $tags -notcontains 'Scenario' -and $title -notmatch '\[[A-Z]{2}(\/[A-Z]{2})+\]') { 'sure' } else { 'douteuse' }
}

# ---------- 1. base RimSort ----------
$db = Join-Path $here 'work\rimsort\steamDB.json'
New-Item -ItemType Directory -Force (Split-Path $db) | Out-Null
if (-not (Test-Path $db) -or ((Get-Date) - (Get-Item $db).LastWriteTime).TotalDays -gt $DbMaxDays) {
    Write-Host 'Téléchargement de steamDB.json (RimSort, environ 50 Mo)...'
    Invoke-WebRequest 'https://raw.githubusercontent.com/RimSort/Steam-Workshop-Database/main/steamDB.json' -OutFile $db -UseBasicParsing
}
$s = [IO.File]::ReadAllText($db)
$dbDate = [DateTimeOffset]::FromUnixTimeSeconds([long][regex]::Match($s, '"version":\s*(\d+)').Groups[1].Value).LocalDateTime
Write-Host ("Base RimSort du {0:dd/MM/yyyy}" -f $dbDate)
$cand = [ordered]@{}   # id -> @{ titre; source; tags; cibles }
$starts = [regex]::Matches($s, '\n        "(\d+)": \{')
$nTr = 0
for ($k = 0; $k -lt $starts.Count; $k++) {
    $a = $starts[$k].Index; $e = if ($k + 1 -lt $starts.Count) { $starts[$k + 1].Index } else { $s.Length }
    $blk = $s.Substring($a, $e - $a)
    $m = [regex]::Match($blk, '"steamName":\s*"((?:[^"\\]|\\.)*)"'); if (-not $m.Success) { continue }
    $title = try { [regex]::Unescape($m.Groups[1].Value) } catch { $m.Groups[1].Value }
    $tags = @([regex]::Matches($blk, '"tag":\s*"([^"]+)"') | ForEach-Object { $_.Groups[1].Value })
    $isTr = $tags -contains 'Translation'; if ($isTr) { $nTr++ }
    $c = Get-Class $title $tags; if (-not $c) { continue }
    $deps = @()
    $dm = [regex]::Match($blk, '(?s)"dependencies":\s*\{(.*?)\n            \}')
    if ($dm.Success) { $deps = @([regex]::Matches($dm.Groups[1].Value, '(?s)"(\d+)":\s*\[\s*"((?:[^"\\]|\\.)*)"') | ForEach-Object { "$($_.Groups[1].Value) $(try { [regex]::Unescape($_.Groups[2].Value) } catch { $_.Groups[2].Value })" }) }
    $cand[$starts[$k].Groups[1].Value] = @{ source = 'RimSort'; tags = ($tags -join ','); cibles = ($deps -join ' | ') }
}
Write-Host ("RimSort : {0} articles, {1} au tag Translation, {2} au titre français" -f $starts.Count, $nTr, $cand.Count)

# ---------- 2. pages du Workshop (articles récents) ----------
function Get-Web([string]$url) {
    $sha = [Security.Cryptography.SHA1]::Create().ComputeHash($utf8.GetBytes($url))
    $f = Join-Path $cache (([BitConverter]::ToString($sha) -replace '-', '').Substring(0, 20) + '.html')
    if ((Test-Path $f) -and ((Get-Date) - (Get-Item $f).LastWriteTime).TotalDays -lt 1) { return [IO.File]::ReadAllText($f) }
    for ($try = 1; ; $try++) {
        Start-Sleep -Seconds 4
        try { $wc = New-Object Net.WebClient; $wc.Encoding = $utf8; $wc.Headers['User-Agent'] = 'Mozilla/5.0'; $t = $wc.DownloadString($url); [IO.File]::WriteAllText($f, $t, $utf8); return $t }
        catch { if ($try -ge 4) { Write-Warning "Page illisible ($url) : $($_.Exception.Message)"; return '' }; Write-Host "  Steam limite les lectures, pause de $(60 * $try) s"; Start-Sleep -Seconds (60 * $try) }
    }
}
$webIds = New-Object System.Collections.Generic.List[string]
if (-not $NoWeb) {
    $cut = $dbDate.AddDays(-30)
    $queries = @('requiredtags%5B%5D=Translation', 'searchtext=traduction', 'searchtext=fran%C3%A7ais', 'searchtext=french')
    foreach ($q in $queries) {
        $sort = if ($Full) { 'textsearch' } else { 'mostrecent' }
        if ($Full -and $q -like 'requiredtags*') { continue }
        $n = 0
        for ($p = 1; $p -le $MaxPages; $p++) {
            $html = Get-Web "https://steamcommunity.com/workshop/browse/?appid=294100&section=readytouseitems&$q&browsesort=$sort&p=$p&numperpage=30"
            $ids = @([regex]::Matches($html, 'sharedfiles/filedetails/\?id=(\d+)') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique)
            if (-not $ids.Count) { break }
            foreach ($id in $ids) { if (-not $webIds.Contains($id)) { $webIds.Add($id); $n++ } }
            if (-not $Full) {
                $det = Invoke-Details $ids
                $newest = ($det.Values | ForEach-Object { [long]$_.time_created } | Measure-Object -Maximum).Maximum
                if ($newest -and [DateTimeOffset]::FromUnixTimeSeconds($newest).LocalDateTime -lt $cut) { break }
            }
        }
        Write-Host ("Workshop ({0}) : {1} article(s), {2} page(s)" -f [uri]::UnescapeDataString($q), $n, [Math]::Min($p, $MaxPages))
    }
}

# ---------- 3. détails actuels et classement ----------
# Nos propres publications (familles du pack, mods Dibolic) ne sont pas des traductions tierces (30/12/2026).
$own = @{}; foreach ($r0 in (Split-Path $here -Parent), (Split-Path (Split-Path $here -Parent) -Parent)) { Get-ChildItem $r0 -Directory | ForEach-Object { $pf = Join-Path $_.FullName 'About\PublishedFileId.txt'; if (Test-Path -LiteralPath $pf) { $own[([IO.File]::ReadAllText($pf)).Trim()] = 1 } } }
$all = @(@($cand.Keys) + @($webIds | Where-Object { -not $cand.Contains($_) }) | Where-Object { -not $own[$_] })
Write-Host "Détails Steam de $($all.Count) article(s)..."
$det = Invoke-Details $all
$rows = foreach ($id in $all) {
    $d = $det[$id]; $c = $cand[$id]
    $ok = $d -and [int]$d.result -eq 1 -and [string]$d.consumer_app_id -eq '294100'
    $title = if ($ok -and $d.title) { [string]$d.title } else { '' }
    $tags = if ($ok -and $d.tags) { ($d.tags | ForEach-Object { $_.tag }) -join ',' } elseif ($c) { $c.tags } else { '' }
    $cls = Get-Class $title @($tags -split ',')
    if (-not $ok) { if (-not $c) { continue }; $cls = 'indisponible' } elseif (-not $cls) { continue }
    $etat = if ($reg.Contains($id)) { 'registre' } elseif (Test-Path (Join-Path $ws $id)) { 'abonné' } elseif ($cls -eq 'indisponible') { 'indisponible' } else { 'nouveau' }
    [pscustomobject][ordered]@{ id = $id; titre = $(if ($title) { $title } else { '' }); classement = $cls
        source = $(if ($c) { 'RimSort' } else { 'Workshop' }); etat = $etat; tags = $tags; cibles = $(if ($c) { $c.cibles } else { '' })
        majSteam = $(if ($ok -and $d.time_updated) { [DateTimeOffset]::FromUnixTimeSeconds([long]$d.time_updated).LocalDateTime.ToString('dd/MM/yyyy') } else { '' }) }
}
$rows | Sort-Object classement, titre | Export-Csv (Join-Path $work 'candidats.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
$rows | Group-Object classement, etat | Sort-Object Name | ForEach-Object { '{0,-28} {1,5}' -f $_.Name, $_.Count }

if (-not $WhatIf) {
    $added = 0
    foreach ($r in $rows | Where-Object { $_.classement -eq 'sure' -and $_.etat -in 'nouveau', 'abonné' }) {
        $reg[$r.id] = [pscustomobject][ordered]@{ id = $r.id; titre = $r.titre; source = "recherche $($r.source)"; ajoutee = $today; cibles = 'non' }; $added++
    }
    Save-Reg
    Write-Host "Traductions_fr_connues.csv : $added ajoutée(s), $($reg.Count) en tout. Douteuses à relire : work\traductions_fr\candidats.csv (-Ajouter pour les retenir)."
}
