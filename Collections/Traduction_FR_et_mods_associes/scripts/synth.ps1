param([string]$Paires = 'paires.csv', [string]$Dir = '2026-12-12_collection', [string]$OutCsv = 'couverture.csv')
$S = Split-Path -Parent $MyInvocation.MyCommand.Path
$base = "D:\Jeux\Rimworld\Dibolic_FrenchModsPack\Inventaire\work\fr_embarque\$Dir"
$syn = @{}
foreach ($d in Get-ChildItem $base -Directory) { $f = Join-Path $d.FullName 'synthese.csv'; if (Test-Path $f) { foreach ($r in Import-Csv $f -Delimiter ';' -Encoding UTF8) { $tr = if ($r.francaisDe -match '\(([^()]+)\)$') { $Matches[1] } else { '' }; $syn["$($r.mod)=$tr"] = $r } } }
$rows = foreach ($p in Import-Csv (Join-Path $S $Paires) -Delimiter ';' -Encoding UTF8) {
    $r = $syn["$($p.mod)=$($p.tr)"]
    $o = [ordered]@{ modId = $p.modId; mod = $p.mod; trId = $p.trId; tr = $p.tr; via = $p.via; entrees = ''; trouvees = ''; couverture = ''; pct = -1; defauts = ''; pctDefauts = ''; niveau = 'non mesuré' }
    if ($r) {
        $o.entrees = $r.entrees; $o.trouvees = $r.trouvees; $o.couverture = $r.couverture; $o.pct = [int]($r.couverture -replace '\D', '')
        $bad = [int]$r.identiques + [int]$r.motsAnglais + [int]$r.vides
        $o.defauts = "ident $($r.identiques), anglais $($r.motsAnglais), vides $($r.vides), tu $($r.tutoiement), ph $($r.placeholdersNumAbsents), offic $($r.ecartsOfficiel)"
        $o.pctDefauts = if ([int]$r.trouvees) { [math]::Round(100.0 * $bad / [int]$r.trouvees) } else { 0 }
        $o.niveau = if ([int]$r.entrees -eq 0) { 'rien à traduire' } elseif ($o.pct -ge 90) { 'complète' } elseif ($o.pct -ge 60) { 'partielle' } else { 'insuffisante' }
        if ($o.niveau -ne 'rien à traduire' -and $o.pctDefauts -ge 15) { $o.niveau += ' + défauts' }
    }
    [pscustomobject]$o
}
$rows | Export-Csv (Join-Path $S $OutCsv) -Delimiter ';' -NoTypeInformation -Encoding UTF8
$rows | Group-Object niveau | Sort-Object Name | ForEach-Object { '  {0} : {1}' -f $_.Name, $_.Count }
