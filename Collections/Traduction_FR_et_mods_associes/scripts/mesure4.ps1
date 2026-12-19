$S = Split-Path -Parent $MyInvocation.MyCommand.Path
$inv = 'D:\Jeux\Rimworld\Dibolic_FrenchModsPack\Inventaire'
$p = @(Import-Csv (Join-Path $S 'paires4.csv') -Delimiter ';' -Encoding UTF8)
$rounds = @{}
foreach ($g in $p | Group-Object mod) { $i = 0; foreach ($x in $g.Group) { $i++; if (-not $rounds[$i]) { $rounds[$i] = @() }; $rounds[$i] += $x } }
foreach ($i in ($rounds.Keys | Sort-Object)) {
    $r = $rounds[$i]
    $ids = ($r.mod | Select-Object -Unique) -join ','
    $ref = ($r | ForEach-Object { "$($_.mod)=$($_.tr)" }) -join ','
    & (Join-Path $inv 'Test-FrEmbarque.ps1') -Ids $ids -Ref $ref -Rapide -Parallel 6 -Mesures (Join-Path $inv 'work\mesures_collection') -Out (Join-Path $inv "work\fr_embarque\2026-12-12_remplacants2\r$i") 2>&1 | Out-String -Width 200
}
