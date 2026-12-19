$I = 'D:\Jeux\Rimworld\Dibolic_FrenchModsPack\Inventaire'; $W = Split-Path -Parent $MyInvocation.MyCommand.Path
$a = Import-Csv "$W\absentes7.csv" -Delimiter ';' -Encoding UTF8
$byId = @{}; $byPid = @{}
Import-Csv "$I\work\inventory.csv" -Delimiter ';' -Encoding UTF8 | ForEach-Object { $leaf = Split-Path -Leaf $_.dossier; if (-not $byId[$leaf] -or $_.source -eq 'workshop') { $byId[$leaf] = $_ }; $k = $_.packageId.ToLower(); if (-not $byPid[$k] -or $_.source -eq 'workshop') { $byPid[$k] = $_ } }
$cib = @{}; Import-Csv "$I\Traductions_tierces_cibles.csv" -Delimiter ';' -Encoding UTF8 | ForEach-Object { $cib[$_.packageId.ToLower()] = @($_.cibles -split '[,\s]+' | Where-Object { $_ }) }
function MaxV($v) { ($v -split ',' | ForEach-Object { $m = [regex]::Match($_, '(\d+)\.(\d+)'); if ($m.Success) { [int]$m.Groups[1].Value * 100 + [int]$m.Groups[2].Value } } | Measure-Object -Maximum).Maximum }
$pairs = foreach ($x in $a) {
    $t = $byId[$x.trId]; if (-not $t) { continue }
    # targets: declared targets of the translation, else the downloaded target mods
    $mods = @(); foreach ($c in @($cib[$t.packageId.ToLower()])) { if ($c -and $c -notlike 'ludeon.*' -and $byPid[$c.ToLower()]) { $mods += $byPid[$c.ToLower()] } }
    foreach ($i in ($x.ids -split ',' | Where-Object { $_ })) { if ($byId[$i] -and $byId[$i].packageId -notin $mods.packageId) { $mods += $byId[$i] } }
    foreach ($m in $mods) {
        if ((MaxV $m.versions) -lt 106) { continue }
        [pscustomobject][ordered]@{ trId = $x.trId; tr = $t.packageId; trNom = $t.nom; modId = (Split-Path -Leaf $m.dossier); mod = $m.packageId; modNom = $m.nom; modSrc = $m.source }
    }
}
$pairs | Export-Csv "$W\paires7.csv" -Delimiter ';' -NoTypeInformation -Encoding UTF8
"couples: $(@($pairs).Count) ; traductions: $(@($pairs.trId | Sort-Object -Unique).Count) ; mods: $(@($pairs.mod | Sort-Object -Unique).Count)"
$miss = @($a | Where-Object { $_.trId -notin $pairs.trId }); "sans couple : $($miss.Count)"; $miss | ForEach-Object { "  $($_.trId) $($_.trNom)" }
