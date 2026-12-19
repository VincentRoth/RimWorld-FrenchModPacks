# Order of the expected items (12/12/2026, request of the user): each translation preceded by the mod(s) it translates
# (reference translation of step 8, mods in alphabetical order), groups in alphabetical order of the translation.
# Mods without a measured reference: the kept translation that covers them best (any coverage), else the collection
# translation that targets them (analyse.csv, column paires); the rest at the end. Returns an ordered list of ids.
param([System.Collections.IDictionary]$Exp, [string[]]$Children)
$S = Split-Path -Parent $MyInvocation.MyCommand.Path
$fr = [System.Globalization.CultureInfo]::GetCultureInfo('fr-FR').CompareInfo
$opt = [System.Globalization.CompareOptions]'IgnoreCase, IgnoreNonSpace, IgnoreSymbols'
function Key($id) { ([string]$Exp[$id]).Trim() }
$byTitle = [System.Collections.Generic.Comparer[string]]::Create([Comparison[string]] { param($a, $b) $r = $fr.Compare((Key $a), (Key $b), $opt); if ($r) { $r } else { [string]::CompareOrdinal($a, $b) } })
$an = @{}; Import-Csv (Join-Path $S 'analyse.csv') -Delimiter ';' -Encoding UTF8 | ForEach-Object { $an[$_.id] = $_ }
$add = @{}; Import-Csv (Join-Path $S 'actions.csv') -Delimiter ';' -Encoding UTF8 | Where-Object action -eq 'ajouter' | ForEach-Object { $add[$_.id] = $_ }
$items = @($Exp.Keys | Where-Object { $_ -notin $Children })
$isTr = @{}; foreach ($id in $items) { if (($an[$id] -and $an[$id].type -eq 'traduction') -or ($add[$id] -and $add[$id].raison -match '^(traduction|megapack)')) { $isTr[$id] = 1 } }
$trOf = @{}
# 1.7 republications: the new id inherits the pairs of the old one (versions17_cmp.csv)
$alias = @{}; $vf = Join-Path $S 'versions17_cmp.csv'; if (Test-Path $vf) { Import-Csv $vf -Delimiter ';' -Encoding UTF8 | Where-Object { $_.meme -eq 'True' -and $_.retenu -like 'oui*' } | ForEach-Object { $alias[$_.nouveau] = $_.ancien } }
foreach ($r in Import-Csv (Join-Path $S 'references.csv') -Delimiter ';' -Encoding UTF8) { if ($Exp.Contains($r.modId) -and $isTr[$r.trId]) { $trOf[$r.modId] = $r.trId } }
$cov = @(); foreach ($f in 'couverture.csv', 'couverture2.csv', 'couverture6.csv', 'couverture7.csv') { $p = Join-Path $S $f; if (Test-Path $p) { $cov += @(Import-Csv $p -Delimiter ';' -Encoding UTF8) } }
foreach ($id in $items) {
    if ($isTr[$id] -or $trOf[$id]) { continue }
    $b = $cov | Where-Object { $_.modId -eq $id -and $isTr[$_.trId] } | Sort-Object { [int]$_.pct } -Descending | Select-Object -First 1
    if ($b) { $trOf[$id] = $b.trId; continue }
    $olds = @($id) + @($alias[$id])
    $t = $items | Where-Object { $isTr[$_] -and $an[$_] -and @(@($an[$_].paires -split ',') | Where-Object { $_ -in $olds }).Count } | Select-Object -First 1
    if ($t) { $trOf[$id] = $t }
}
$modsOf = @{}; foreach ($m in $trOf.Keys) { $t = $trOf[$m]; if (-not $modsOf[$t]) { $modsOf[$t] = New-Object System.Collections.Generic.List[string] }; $modsOf[$t].Add($m) }
$trs = [string[]]@($items | Where-Object { $isTr[$_] }); [Array]::Sort($trs, $byTitle)
$order = New-Object System.Collections.Generic.List[string]
foreach ($t in $trs) {
    if ($modsOf[$t]) { $ms = [string[]]$modsOf[$t]; [Array]::Sort($ms, $byTitle); foreach ($m in $ms) { $order.Add($m) } }
    $order.Add($t)
}
$rest = [string[]]@($items | Where-Object { -not $isTr[$_] -and -not $trOf[$_] })
if ($rest.Count) { [Array]::Sort($rest, $byTitle); foreach ($m in $rest) { $order.Add($m) } }
foreach ($c in $Children) { if ($Exp.Contains($c)) { $order.Add($c) } }
Write-Host "ordre : $($trs.Count) traductions, $($trOf.Count) mods rattachés, $($rest.Count) sans traduction en fin : $((@($rest) | ForEach-Object { Key $_ }) -join ', ')"
, $order.ToArray()
