$ErrorActionPreference = 'Stop'
$pack = 'D:\Jeux\Rimworld\Dibolic_FrenchModsPack'
$C = Join-Path $pack 'Collections\Traduction_FR_et_mods_associes'
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$dec = Import-Csv (Join-Path $C 'decisions_mods.csv') -Delimiter ';' -Encoding UTF8
$act = Import-Csv (Join-Path $C 'actions.csv') -Delimiter ';' -Encoding UTF8
$cov = Import-Csv (Join-Path $C 'couverture.csv') -Delimiter ';' -Encoding UTF8
$reg = Import-Csv (Join-Path $pack 'Inventaire\Francais_embarque.csv') -Delimiter ';' -Encoding UTF8
$inv = Import-Csv (Join-Path $pack 'Inventaire\work\inventory.csv') -Delimiter ';' -Encoding UTF8
$hors = Import-Csv (Join-Path $pack 'Inventaire\work\FrEmbarque_hors_inventaire.csv') -Delimiter ';' -Encoding UTF8
$fam = Get-Content (Join-Path $pack 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$inPack = @{}; foreach ($f in $fam) { foreach ($m in $f.mods) { $inPack[([string]$m.packageId).ToLower()] = $f.folder } }
$regBy = @{}; foreach ($r in $reg) { $regBy[$r.packageId] = $r }
$invBy = @{}; foreach ($r in $inv) { $invBy[([string]$r.packageId).ToLower()] = $r }
$horsBy = @{}; foreach ($r in $hors) { $horsBy[$r.packageId] = $r }
$trIds = @{}; foreach ($r in $cov) { $trIds[$r.trId] = 1 }
$actBy = @{}; foreach ($a in $act) { $actBy[$a.id] = $a }
# best translation coverage per mod id
$best = @{}; foreach ($r in $cov) { $p = [int]$r.pct; if (-not $best.ContainsKey($r.modId) -or $best[$r.modId] -lt $p) { $best[$r.modId] = $p } }

$cands = [System.Collections.Generic.List[object]]::new()
foreach ($d in $dec) { $cands.Add([pscustomobject]@{ id = $d.id; titre = $d.titre; pid = ([string]$d.packageId).ToLower(); origine = 'collection' }) }
foreach ($a in $act | Where-Object { $_.action -eq 'ajouter' -and -not $trIds[$_.id] }) {
    $ab = Join-Path $ws "$($a.id)\About\About.xml"; $p = ''
    if (Test-Path $ab) { $p = ([string]([xml](Get-Content $ab -Raw -Encoding UTF8)).ModMetaData.packageId).ToLower() }
    if ($p) { $cands.Add([pscustomobject]@{ id = $a.id; titre = $a.titre; pid = $p; origine = 'ajout' }) }
}
$rows = foreach ($c in $cands) {
    $dir = Join-Path $ws $c.id
    if (-not (Test-Path $dir)) { continue }
    $fr = @(Get-ChildItem $dir -Recurse -Directory -Filter 'French*' -ErrorAction SilentlyContinue | Where-Object { $_.Parent.Name -eq 'Languages' })
    if (-not $fr.Count) { continue }
    $nFiles = @($fr | ForEach-Object { Get-ChildItem $_.FullName -Recurse -File -Filter *.xml }).Count
    if (-not $nFiles) { continue }
    $a = $actBy[$c.id]
    $r = $regBy[$c.pid]; $i = $invBy[$c.pid]; $h = $horsBy[$c.pid]
    $estim = if ($i -and $i.frEstCouv) { $i.frEstCouv } elseif ($h) { $h.couverture } else { '' }
    [pscustomobject]@{
        id = $c.id; titre = $c.titre; packageId = $c.pid; origine = $c.origine
        actionCollection = if ($a) { "$($a.action) ($($a.etape))" } else { 'garder' }
        fichiersFr = $nFiles; couvEstimee = $estim; meilleureTradTierce = if ($best.ContainsKey($c.id)) { "$($best[$c.id]) %" } else { '' }
        registre = if ($r) { "$($r.qualite) / $($r.pack)" } else { '' }
        famillePack = $inPack[$c.pid]; inventaire = if ($i) { 'oui' } else { 'non' }
    }
}
$rows | Export-Csv (Join-Path $PSScriptRoot 'frembarque_collection.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
"mods de la collection (et ajouts) avec un français embarqué : $(@($rows).Count)"
$rows | Group-Object { if ($_.registre) { 'au registre' } else { 'hors registre' } } | ForEach-Object { "  $($_.Name) : $($_.Count)" }
