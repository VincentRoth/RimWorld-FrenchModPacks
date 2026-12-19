$S = Split-Path -Parent $MyInvocation.MyCommand.Path
$invd = 'D:\Jeux\Rimworld\Dibolic_FrenchModsPack\Inventaire'
$a = @(Import-Csv (Join-Path $S 'analyse.csv') -Delimiter ';' -Encoding UTF8)
$inColl = @{}; foreach ($r in $a) { $inColl[$r.id] = 1 }
$inv = @{}; foreach ($r in Import-Csv (Join-Path $invd 'work\inventory.csv') -Delimiter ';' -Encoding UTF8) { $k = $r.packageId.ToLowerInvariant(); if (-not $inv[$k] -or $r.source -eq 'workshop') { $inv[$k] = $r } }
function VerNum([string]$s) { $m = [regex]::Match($s, '(\d+)\.(\d+)'); if ($m.Success) { [int]$m.Groups[1].Value * 100 + [int]$m.Groups[2].Value } else { -1 } }
function MaxV([string]$v) { (@($v -split ',' | ForEach-Object { VerNum $_ }) | Measure-Object -Maximum).Maximum }
$out = foreach ($t in Import-Csv (Join-Path $invd 'Traductions_tierces_cibles.csv') -Delimiter ';' -Encoding UTF8) {
    $tr = $inv[$t.packageId.ToLowerInvariant()]; if (-not $tr -or $tr.source -ne 'workshop') { continue }
    if ($inColl[$tr.dossier]) { continue }
    $cib = @($t.cibles -split '[,\s]+' | Where-Object { $_ } | ForEach-Object { $inv[$_.ToLowerInvariant()] } | Where-Object { $_ -and $_.source -eq 'workshop' })
    [pscustomobject][ordered]@{ trId = $tr.dossier; traduction = $tr.nom; trPid = $t.packageId; trMax = (MaxV $tr.versions); nbCibles = @($t.cibles -split '[,\s]+' | Where-Object { $_ }).Count; ciblesInstallees = $cib.Count
        ciblesHorsCollection = @($cib | Where-Object { -not $inColl[$_.dossier] }).Count; cibles = (@($cib | ForEach-Object { "$($_.dossier) $($_.nom) ($(MaxV $_.versions))" }) -join ' | ') }
}
$out | Export-Csv (Join-Path $S 'ajouts_candidats.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
"traductions installées hors collection : $(@($out).Count)"
$out | Sort-Object { -[int]$_.ciblesInstallees } | ForEach-Object { '{0} {1} [{2}] cibles {3}/{4} : {5}' -f $_.trId, $_.traduction, $_.trMax, $_.ciblesInstallees, $_.nbCibles, $(if ($_.cibles.Length -gt 140) { $_.cibles.Substring(0, 140) + '…' } else { $_.cibles }) }
