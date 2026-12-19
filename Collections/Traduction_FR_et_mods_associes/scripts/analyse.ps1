$ErrorActionPreference = 'Stop'
$S = Split-Path -Parent $MyInvocation.MyCommand.Path
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$acf = 'C:\Program Files (x86)\Steam\steamapps\workshop\appworkshop_294100.acf'
$inv = 'D:\Jeux\Rimworld\Dibolic_FrenchModsPack\Inventaire'
$utf8 = New-Object System.Text.UTF8Encoding($false)

function VerNum([string]$s) { $m = [regex]::Match($s, '(\d+)\.(\d+)'); if ($m.Success) { [int]$m.Groups[1].Value * 100 + [int]$m.Groups[2].Value } else { -1 } }
function VerStr([int]$n) { if ($n -lt 0) { '?' } else { '{0}.{1}' -f [Math]::Floor($n / 100), ($n % 100) } }

# Steam update times
$upd = @{}
$txt = [IO.File]::ReadAllText($acf)
foreach ($m in [regex]::Matches($txt, '"(\d+)"\s*\{\s*"size"\s*"\d+"\s*"timeupdated"\s*"(\d+)"')) { $upd[$m.Groups[1].Value] = [int64]$m.Groups[2].Value }

# No Version Warning (1.7) and Use This Instead
$nvw = @{}
foreach ($v in '1.7') { $f = Join-Path $ws "2599504692\$v\ModIdsToFix.xml"; foreach ($m in [regex]::Matches([IO.File]::ReadAllText($f), '<li>([^<]+)</li>')) { $nvw[$m.Groups[1].Value.Trim().ToLowerInvariant()] = $v } }
$uti = @{}
$rj = [IO.File]::ReadAllText((Join-Path $ws '3396308787\replacements.json')) | ConvertFrom-Json
foreach ($r in $rj.rules) { $uti[[string]$r.oldWorkshopId] = $r }
$utiByPid = @{}
foreach ($r in $rj.rules) { if ($r.oldPackageId) { $utiByPid[([string]$r.oldPackageId).ToLowerInvariant()] = $r } }

# third-party translation targets
$tt = @{}
foreach ($r in (Import-Csv (Join-Path $inv 'Traductions_tierces_cibles.csv') -Delimiter ';' -Encoding UTF8)) { $tt[$r.packageId.ToLowerInvariant()] = @($r.cibles -split '[,\s]+' | Where-Object { $_ } | ForEach-Object { $_.ToLowerInvariant() }) }

$items = foreach ($l in [IO.File]::ReadAllLines((Join-Path $S 'collection.tsv'), $utf8)) {
    $p = $l -split "`t"; [pscustomobject]@{ id = $p[0]; auteur = $p[1]; titre = $p[2] }
}

$rows = foreach ($it in $items) {
    $dir = Join-Path $ws $it.id
    $o = [ordered]@{ id = $it.id; auteur = $it.auteur; titre = $it.titre; local = 'non'; packageId = ''; nom = ''; versions = ''; maxVer = ''; nvw17 = ''; majSteam = ''; type = 'mod'; ciblesPid = ''; depends = ''; dll = '' }
    $about = Join-Path $dir 'About\About.xml'
    if (Test-Path -LiteralPath $about) {
        $o.local = 'oui'
        $x = New-Object System.Xml.XmlDocument
        try { $x.Load($about) } catch { $x.LoadXml(([IO.File]::ReadAllText($about) -replace '&(?!amp;|lt;|gt;|quot;|apos;|#)', '&amp;')) }
        $md = $x.SelectSingleNode('/ModMetaData')
        $o.packageId = ([string]$md.packageId).Trim()
        $o.nom = ([string]$md.name).Trim()
        $vs = @($md.SelectNodes('supportedVersions/li') | ForEach-Object { $_.InnerText.Trim() })
        $folders = @(Get-ChildItem -LiteralPath $dir -Directory | Where-Object { $_.Name -match '^\d+\.\d+$' } | ForEach-Object { $_.Name })
        $o.versions = ($vs -join ',')
        $mx = (@($vs + $folders | ForEach-Object { VerNum $_ }) | Measure-Object -Maximum).Maximum
        $o.maxVer = VerStr $mx
        $deps = @($md.SelectNodes('modDependencies/li/packageId') | ForEach-Object { $_.InnerText.Trim().ToLowerInvariant() }) + @($md.SelectNodes('loadAfter/li') | ForEach-Object { $_.InnerText.Trim().ToLowerInvariant() })
        $o.depends = (@($deps | Select-Object -Unique) -join ',')
        $lastV = @($folders | Sort-Object { VerNum $_ } -Descending | Select-Object -First 1); $o.dll = if (@(Get-ChildItem -LiteralPath $dir -Recurse -Filter *.dll -File -ErrorAction SilentlyContinue).Count) { 'oui' } else { 'non' }
    }
    $pk = $o.packageId.ToLowerInvariant()
    if ($pk -and $nvw.ContainsKey($pk)) { $o.nvw17 = 'oui' }
    if ($upd.ContainsKey($it.id)) { $o.majSteam = ([DateTimeOffset]::FromUnixTimeSeconds($upd[$it.id])).ToString('yyyy-MM-dd') }
    $nm = "$($it.titre) | $($o.nom)"
    $isTr = ($pk -and $tt.ContainsKey($pk)) -or ($nm -match '(?i)\[fr\]|\(fr\)|fran[cç]ais|french (translation|pack|traduction)|traduction') -or ($nm -cmatch '\bFR\b|\bFr\b')
    if ($isTr) { $o.type = 'traduction'; if ($pk -and $tt.ContainsKey($pk)) { $o.ciblesPid = ($tt[$pk] -join ',') } }
    $r = $uti[$it.id]; if (-not $r -and $pk) { $r = $utiByPid[$pk] }
    $o.utiId = if ($r) { [string]$r.newWorkshopId } else { '' }
    $o.utiNom = if ($r) { [string]$r.newName } else { '' }
    $o.utiVersions = if ($r) { (@($r.newVersions) -join ',') } else { '' }
    $o.utiPid = if ($r) { ([string]$r.newPackageId).ToLowerInvariant() } else { '' }
    [pscustomobject]$o
}

# pairing: translation -> mods in collection (by target packageId, else by dependency)
$byPid = @{}
foreach ($r in $rows) { if ($r.type -eq 'mod' -and $r.packageId) { $k = $r.packageId.ToLowerInvariant(); if (-not $byPid[$k]) { $byPid[$k] = @() }; $byPid[$k] += $r } }
foreach ($r in $rows) {
    $r | Add-Member paires ''
}
function NormName([string]$s) { $s = $s.ToLowerInvariant() -replace '\[[^\]]*\]|\([^)]*\)', ' ' -replace '\b(continued|forked|fork|fr|french|traduction|unofficial|adopted|deprecated|legacy|reborn|revived)\b', ' ' -replace '[^\p{L}\p{N}]+', ' '; $s.Trim() }
$byName = @{}
foreach ($r in $rows | Where-Object type -eq 'mod') { foreach ($n in @((NormName $r.titre), (NormName $r.nom)) | Where-Object { $_ } | Select-Object -Unique) { if (-not $byName[$n]) { $byName[$n] = @() }; $byName[$n] += $r } }
$fw = 'brrainz.harmony', 'unlimitedhugs.hugslib', 'oskarpotocki.vanillafactionsexpanded.core', 'ludeon.rimworld'
foreach ($r in $rows | Where-Object type -eq 'traduction') {
    $c = @($r.ciblesPid -split ',' | Where-Object { $_ })
    if (-not $c.Count) { $c = @($r.depends -split ',' | Where-Object { $_ -and $_ -notin $fw -and $_ -notlike 'ludeon.*' }); $r.ciblesPid = ($c -join ',') }
    $c = @($c + @($c | Where-Object { $utiByPid.ContainsKey($_) } | ForEach-Object { ([string]$utiByPid[$_].newPackageId).ToLowerInvariant() }))
    $ids = @($c | ForEach-Object { $byPid[$_] } | Where-Object { $_ } | ForEach-Object { $_.id })
    foreach ($n in @((NormName $r.titre), (NormName $r.nom)) | Where-Object { $_ }) { $ids += @($byName[$n] | Where-Object { $_ } | ForEach-Object { $_.id }) }
    $ids = @($ids | Select-Object -Unique)
    $r.paires = ($ids -join ',')
    foreach ($m in $rows | Where-Object { $_.id -in $ids }) { $m.paires = (@(@($m.paires -split ',' | Where-Object { $_ }) + $r.id) | Select-Object -Unique) -join ',' }
}
$rows | Export-Csv (Join-Path $S 'analyse.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
$rows | Group-Object type | ForEach-Object { '{0}: {1}' -f $_.Name, $_.Count }
'mods sans traduction dans la collection : ' + @($rows | Where-Object { $_.type -eq 'mod' -and -not $_.paires }).Count
'traductions sans mod : ' + @($rows | Where-Object { $_.type -eq 'traduction' -and -not $_.paires }).Count
'mods par version max :'; $rows | Where-Object type -eq 'mod' | Group-Object maxVer | Sort-Object Name | ForEach-Object { '  {0}: {1} (NVW1.7 {2})' -f $_.Name, $_.Count, @($_.Group | Where-Object nvw17).Count }
'traductions par version max :'; $rows | Where-Object type -eq 'traduction' | Group-Object maxVer | Sort-Object Name | ForEach-Object { '  {0}: {1}' -f $_.Name, $_.Count }
'remplaçants UTI : ' + @($rows | Where-Object utiId).Count
