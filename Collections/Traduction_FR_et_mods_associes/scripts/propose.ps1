param([int]$Seuil = 80, [switch]$SansVE, [string]$Sans5 = '', [switch]$Retirer16, [string]$Garder = '3819564198,3488373703', [string]$MegapacksSeuls = '3848098956,3804256916', [string]$Doublons = '826366050:2924683289,2800857642:2822998389,2195469123:3041021442,3542200033:3047900708,3361231919:2785945337')
$ErrorActionPreference = 'Stop'
$S = Split-Path -Parent $MyInvocation.MyCommand.Path
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$a = @(Import-Csv (Join-Path $S 'analyse.csv') -Delimiter ';' -Encoding UTF8); $byId = @{}; foreach ($r in $a) { $byId[$r.id] = $r }
$d = @(Import-Csv (Join-Path $S 'decisions_mods.csv') -Delimiter ';' -Encoding UTF8)
$cov = @(Import-Csv (Join-Path $S 'couverture.csv') -Delimiter ';' -Encoding UTF8)
$cov2 = if (Test-Path (Join-Path $S 'couverture2.csv')) { @(Import-Csv (Join-Path $S 'couverture2.csv') -Delimiter ';' -Encoding UTF8) } else { @() }
$bestOf = @{}   # modId -> best pair
foreach ($g in $cov | Group-Object modId) { $bestOf[$g.Name] = $g.Group | Sort-Object { [int]$_.pct } -Descending | Select-Object -First 1 }
function Title($id) { if ($byId[$id]) { $byId[$id].titre } else { $f = Join-Path $ws "$id\About\About.xml"; if (-not (Test-Path -LiteralPath $f)) { $f = Join-Path 'D:\Jeux\Rimworld\Miroir\mods\steamapps\workshop\content\294100' "$id\About\About.xml" }; if (Test-Path -LiteralPath $f) { ([regex]::Match([IO.File]::ReadAllText($f), '<name>([^<]+)')).Groups[1].Value } else { $id } } }

$act = New-Object System.Collections.Generic.List[object]   # id, action, etape, raison
function Add-Act($id, $action, $etape, $raison) { $act.Add([pscustomobject][ordered]@{ id = $id; titre = (Title $id); action = $action; etape = $etape; raison = $raison }) }
$keepMod = @{}; $usedTr = @{}

$garde = @($Garder -split ',')
$decById = @{}; foreach ($x in $d) { $decById[$x.id] = $x }
foreach ($m0 in $d) {
    $m = $m0
    if ($m.id -in $garde) { $keepMod[$m.id] = 1; continue }
    $trs = @($m.traductions -split ',' | Where-Object { $_ })
    $rep = $m.remplacant
    $hop = $decById[$rep]; if ($hop -and $hop.remplacant -and $hop.remplacantEtat -in '1.7', '1.6' -and $hop.etat -ne '1.7') { $m = $hop.PSObject.Copy(); $m.id = $m0.id; $m.titre = $m0.titre; $m.etat = $m0.etat; $m.maxVer = $m0.maxVer; $m.abandonTitre = $m0.abandonTitre; $m.traductions = $m0.traductions; $rep = $m.remplacant }
    $repOk = $rep -and $m.remplacantEtat -in '1.7', '1.6' -and $m.etat -ne '1.7' -and $m.traductionCompatible -like 'oui*'
    if ($m.etat -eq '<=1.5' -or ($m.etat -eq '1.6' -and ($Retirer16 -or $m.abandonTitre)) -or ($m.abandonTitre -and $m.etat -ne '1.7')) {
        if ($repOk) {
            Add-Act $m.id 'retirer' '2' "remplacé par $rep $($m.remplacantNom) ($($m.remplacantEtat))"
            $b = $bestOf[$rep]
            if ($m.remplacantLocal -ne 'oui') { Add-Act $rep 'à télécharger puis évaluer' '2' "remplaçant de $($m.titre), traduction compatible (packageId)" ; foreach ($t in $trs) { $usedTr[$t] = "remplaçant non mesuré" } }
            elseif ($b -and [int]$b.pct -lt $Seuil -and [int]$b.entrees -gt 0) { Add-Act $rep 'ne pas ajouter' '3' "remplaçant, traduction $($b.couverture) ($($b.trouvees)/$($b.entrees))" }
            else { if ($m.remplacantDansCollection -ne 'oui') { Add-Act $rep 'ajouter' '2' "remplace $($m.titre) ($($m.etat)), traduction $(if ($b) { $b.couverture } else { '?' })" }; $keepMod[$rep] = 1; if ($b) { $usedTr[$b.trId] = 1; foreach ($p in $cov | Where-Object { $_.modId -eq $rep -and [int]$_.pct -ge $Seuil }) { $usedTr[$p.trId] = 1 } } }
        } else {
            $why = if ($m.etat -eq '<=1.5') { "dernière version $($m.maxVer)" } else { "version $($m.maxVer)" }
            if ($m.abandonTitre) { $why += ', abandonné (titre)' }
            if ($rep) { $why += "; remplaçant $rep $($m.remplacantNom) ($($m.remplacantEtat)) : $(if ($m.remplacantEtat -notin '1.7','1.6') { 'pas à jour non plus' } else { 'traduction non compatible' })" }
            Add-Act $m.id 'retirer' '1' $why
        }
        continue
    }
    $b = $bestOf[$m.id]
    if ($b -and [int]$b.entrees -gt 0 -and [int]$b.pct -lt $Seuil) { Add-Act $m.id 'retirer' '3' "meilleure traduction $($b.couverture) ($($b.trouvees)/$($b.entrees), $($byId[$b.trId].titre))"; continue }
    if (-not $trs.Count) { Add-Act $m.id 'retirer' '3' 'aucune traduction dans la collection'; continue }
    $keepMod[$m.id] = 1
    if ($b) { $usedTr[$b.trId] = 1; foreach ($p in $cov | Where-Object { $_.modId -eq $m.id -and [int]$_.pct -ge $Seuil }) { $usedTr[$p.trId] = 1 } } else { foreach ($t in $trs) { $usedTr[$t] = 1 } }
}
# step 5: mods whose embedded French is good (registry, Collections\collection_FrEmbarque.js) and whose translation
# adds no key: the pair leaves this collection (decision of 12/12/2026). Format: modId:trId,...
$dblTr = @{}
foreach ($pair in @($Doublons -split ',' | Where-Object { $_ })) {
    $mid, $tid = $pair -split ':'
    $why = "français intégré du mod jugé bon, $(Title $tid) n'apporte aucune clé de plus"
    $keepMod.Remove($mid); $usedTr.Remove($tid); $dblTr[$tid] = $mid
    $ex = @($act | Where-Object { $_.id -eq $mid -and $_.action -eq 'ajouter' })
    if ($ex.Count) { foreach ($e in $ex) { $e.action = 'ne pas ajouter'; $e.etape = '5'; $e.raison = "$($e.raison) ; $why" } }
    elseif ($byId[$mid]) { Add-Act $mid 'retirer' '5' $why }
}
# translations: removed when they serve no kept mod
foreach ($t in $a | Where-Object type -eq 'traduction') {
    if ($usedTr[$t.id]) { continue }
    if ($dblTr[$t.id]) { Add-Act $t.id 'retirer' '5' "n'apporte rien au français intégré de $(Title $dblTr[$t.id])"; continue }
    $targets = @($t.paires -split ',' | Where-Object { $_ })
    $why = if (-not $targets.Count) { 'aucun mod traduit dans la collection' } elseif (@($targets | Where-Object { $keepMod[$_] }).Count) { "moins de $Seuil % sur les mods gardés" } else { 'mods retirés' }
    Add-Act $t.id 'retirer' 'suite' $why
}
# step 4: additions (translations installed outside the collection)
foreach ($g in $cov2 | Group-Object trId) {
    $good = @($g.Group | Where-Object { [int]$_.pct -ge $Seuil -and [int]$_.entrees -gt 0 })
    if (-not $good.Count) { continue }
    Add-Act $g.Name 'ajouter' '4' $(if ($g.Name -in @($MegapacksSeuls -split ',')) { "megapack ajouté seul, comme celui de Qux : $($good.Count)/$($g.Count) mods à $Seuil % ou plus (mods non ajoutés)" } else { "traduction récente : $($good.Count)/$($g.Count) mods à $Seuil % ou plus" })
    if ($g.Name -in @($MegapacksSeuls -split ',')) { continue }
    foreach ($p in $good) { if (-not $byId[$p.modId] -and -not $keepMod[$p.modId]) { $keepMod[$p.modId] = 1; Add-Act $p.modId 'ajouter' '4' "traduit à $($p.couverture) par $(Title $g.Name)" } }
}
# step 6 (12/12/2026): French translations found on the Workshop (Inventaire\Find-TraductionsFr.ps1, mirror), measured
# like step 4 (couverture6.csv). Same rule; a mod removed at step 3 (translation under the threshold) is kept again when a
# new translation reaches it; a mod whose embedded French is good (registry) is not added for a translation that brings
# nothing measured beyond it (step 5 rule; listed in $Sans5).
# Step 7 (12/12/2026): the same for the translations whose target mod was missing, downloaded to the mirror (couverture7.csv).
$cov3 = @(); foreach ($n in 6, 7) { $f = Join-Path $S "couverture$n.csv"; if (Test-Path $f) { $cov3 += @(Import-Csv $f -Delimiter ';' -Encoding UTF8 | Select-Object *, @{ n = 'etape'; e = { "$n" } }) } }
$skip5 = @{}; foreach ($x in @($Sans5 -split ',' | Where-Object { $_ })) { $skip5[$x] = 1 }
foreach ($g in $cov3 | Group-Object trId) {
    $et = $g.Group[0].etape
    if ($byId[$g.Name] -or @($act | Where-Object { $_.id -eq $g.Name -and $_.action -eq 'ajouter' }).Count) { continue }
    $good = @($g.Group | Where-Object { [int]$_.pct -ge $Seuil -and [int]$_.entrees -gt 0 -and -not $skip5["$($_.modId):$($g.Name)"] })
    if (-not $good.Count) { continue }
    if ($g.Name -in @($MegapacksSeuls -split ',')) { Add-Act $g.Name 'ajouter' $et "megapack trouvé sur le Workshop, ajouté seul comme ceux de Qux et de Bobi : $($good.Count)/$($g.Count) mods à $Seuil % ou plus (mods non ajoutés)"; continue }
    Add-Act $g.Name 'ajouter' $et "traduction trouvée sur le Workshop$(if ($et -eq '7') { ', mod visé téléchargé au miroir' }) : $($good.Count)/$($g.Count) mods à $Seuil % ou plus"
    foreach ($p in $good) {
        $r3 = @($act | Where-Object { $_.id -eq $p.modId -and $_.action -eq 'retirer' -and $_.etape -eq '3' })
        if ($r3.Count) { foreach ($e in $r3) { $e.action = 'garder'; $e.etape = $et; $e.raison = "$($e.raison) ; gardé : traduit à $($p.couverture) par $(Title $g.Name)" }; $keepMod[$p.modId] = 1; continue }
        if (-not $byId[$p.modId] -and -not $keepMod[$p.modId]) { $keepMod[$p.modId] = 1; Add-Act $p.modId 'ajouter' $et "traduit à $($p.couverture) par $(Title $g.Name)" }
    }
}
# Step VE (12/12/2026, decision of the user): Vanilla Expanded mods of the VE team itself (ve_equipe.csv: author Oskar
# Potocki or packageId VanillaExpanded.*, Mlie continuations apart) leave this collection, to stay under Steam's limit of
# about 1,000 items; they are covered by the pack's Vanilla Expanded collection. Extensions by other authors stay.
# Their translations follow at step 8 (no longer the reference of any kept mod).
# 1.7 republications (12/12/2026): a kept mod without the 1.7 tag whose 1.7 version was published apart with the same
# packageId (search17.ps1, versions17_cmp.csv: same normalized title, downloaded to the mirror) is replaced by it, the most
# subscribed when several; the translation still applies (same packageId). Only same-author republications and
# (Continued) takeovers are kept (column retenu); ports by other authors (Unofficial, [1.7]…): original kept (user, 12/12/2026). Coverage rows are copied to the new id.
$v17F = Join-Path $S 'versions17_cmp.csv'
if (Test-Path $v17F) {
    foreach ($g in Import-Csv $v17F -Delimiter ';' -Encoding UTF8 | Where-Object { $_.meme -eq 'True' -and $_.retenu -like 'oui*' } | Group-Object ancien) {
        $old = $g.Name; if (-not $keepMod[$old]) { continue }
        $n = $g.Group | Sort-Object { [int]$_.abonnes } -Descending | Select-Object -First 1
        $why = "version 1.7 publiée à part : $($n.nouveau) $($n.titreN) (même packageId $($n.pidN), $($n.abonnes) abonnés)"
        $ex = @($act | Where-Object { $_.id -eq $old -and $_.action -eq 'ajouter' })
        if ($ex.Count) { foreach ($e in $ex) { $e.action = 'ne pas ajouter'; $e.raison = "$($e.raison) ; $why" } } else { Add-Act $old 'retirer' '2' $why }
        Add-Act $n.nouveau 'ajouter' '2' "remplace $($n.titre) (sans version 1.7), même packageId : traduction compatible"
        $keepMod.Remove($old); $keepMod[$n.nouveau] = 1
        foreach ($name in 'cov', 'cov2', 'cov3') { $arr = Get-Variable $name -ValueOnly; $copies = @($arr | Where-Object modId -eq $old | ForEach-Object { $c = $_.PSObject.Copy(); $c.modId = $n.nouveau; $c }); if ($copies.Count) { Set-Variable $name (@($arr) + $copies) } }
    }
}
$veF = Join-Path $S 've_equipe.csv'; $veOf = @{}; $goneWhy = @{}
# Abandoned (12/12/2026): current Steam title says abandoned/deprecated and no 1.7 tag (steam_attendus.csv, read from the
# Steam API); the step-1 rule read the local About.xml, older (case of Athena Framework, replacement chosen at step 2).
$stF = Join-Path $S 'steam_attendus.csv'
if (Test-Path $stF) {
    foreach ($v in Import-Csv $stF -Delimiter ';' -Encoding UTF8 | Where-Object { $_.titre -match '(?i)\babandon|\bdeprecat|\bdiscontinu' -and $_.tags -notmatch '1\.7' }) {
        $veOf[$v.id] = 1; $goneWhy[$v.id] = 'abandon'; $why = "titre Steam actuel « $($v.titre) » : abandonné, sans version 1.7"
        $ex = @($act | Where-Object { $_.id -eq $v.id -and $_.action -in 'ajouter', 'garder' })
        if ($ex.Count) { foreach ($e in $ex) { $e.action = if ($e.action -eq 'garder') { 'retirer' } else { 'ne pas ajouter' }; $e.etape = '1'; $e.raison = "$($e.raison) ; $why" } }
        elseif ($keepMod[$v.id] -and $byId[$v.id]) { Add-Act $v.id 'retirer' '1' $why }
        $keepMod.Remove($v.id)
    }
}
if ($SansVE -and (Test-Path $veF)) {
    foreach ($v in Import-Csv $veF -Delimiter ';' -Encoding UTF8) {
        $veOf[$v.id] = 1; $why = "mod de l'équipe Vanilla Expanded ($(($v.auteur -split ',')[0].Trim())) : collection Vanilla Expanded du pack"
        $ex = @($act | Where-Object { $_.id -eq $v.id -and $_.action -in 'ajouter', 'garder' })
        if ($ex.Count) { foreach ($e in $ex) { $e.action = if ($e.action -eq 'garder') { 'retirer' } else { 'ne pas ajouter' }; $e.etape = 'VE'; $e.raison = "$($e.raison) ; $why" } }
        elseif ($keepMod[$v.id] -and $byId[$v.id]) { Add-Act $v.id 'retirer' 'VE' $why }
        $keepMod.Remove($v.id)
    }
}
# Step 8 (12/12/2026, decision of the user): one reference translation per mod. Among the translations kept or added that
# cover a kept mod at the threshold or more (megapacks apart, added alone), the one with the most keys found wins, then
# the fewest defects, then the one covering the most kept mods, then the one already in the collection. A translation
# that is the reference of no mod leaves the collection (or is not added).
$mega = @(@($MegapacksSeuls -split ',') + '2789325791')
$addTr = @{}; foreach ($x in $act | Where-Object { $_.action -eq 'ajouter' -and $_.etape -in '4', '6', '7' -and $_.raison -like 'traduction*' }) { $addTr[$x.id] = $x }
$cand = @{}
foreach ($k in $usedTr.Keys) { if ($usedTr[$k] -eq 1 -and $byId[$k] -and $byId[$k].type -eq 'traduction') { $cand[$k] = 'collection' } }
foreach ($k in $addTr.Keys) { $cand[$k] = 'ajout' }
foreach ($k in $mega) { $cand.Remove($k) }
$rows = @(@($cov) + @($cov2) + @($cov3) | Where-Object { $cand[$_.trId] -and $keepMod[$_.modId] -and [int]$_.pct -ge $Seuil -and [int]$_.entrees -gt 0 })
$nMods = @{}; foreach ($g in $rows | Group-Object trId) { $nMods[$g.Name] = @($g.Group.modId | Select-Object -Unique).Count }
$refOf = @{}; $chosen = @{}
foreach ($g in $rows | Group-Object modId) {
    $best = $g.Group | Sort-Object @{ e = { [int]$_.trouvees }; Descending = $true }, @{ e = { [int]$_.pctDefauts } }, @{ e = { $nMods[$_.trId] }; Descending = $true }, @{ e = { if ($cand[$_.trId] -eq 'collection') { 0 } else { 1 } } }, trId | Select-Object -First 1
    $refOf[$g.Name] = $best; $chosen[$best.trId] = 1
}
$measured = @{}; foreach ($r in $rows) { $measured[$r.trId] = 1 }
# translations whose mods at the threshold are all VE-team mods removed above
$veTr = @{}; foreach ($r in @(@($cov) + @($cov2) + @($cov3) | Where-Object { $cand[$_.trId] -and [int]$_.pct -ge $Seuil -and [int]$_.entrees -gt 0 -and $veOf[$_.modId] })) { if (-not $measured[$r.trId]) { $veTr[$r.trId] = 1 } }
foreach ($k in @($cand.Keys)) {
    if ($chosen[$k] -or -not ($measured[$k] -or $veTr[$k])) { continue }
    if ($veTr[$k] -and @($cov + $cov2 + $cov3 | Where-Object { $_.trId -eq $k -and $goneWhy[$_.modId] -eq 'abandon' }).Count) { $why = 'traduit seulement des mods abandonnés ou retirés de cette collection'; $st = '1' }
    elseif ($veTr[$k]) { $why = "traduit seulement des mods de l'équipe Vanilla Expanded, retirés de cette collection"; $st = 'VE' }
    else {
    $st = '8'
    $ms = @($rows | Where-Object trId -eq $k | ForEach-Object { $r = $refOf[$_.modId]; "$(Title $_.modId) : $(Title $r.trId) ($($r.couverture), $($r.trouvees) clés contre $($_.trouvees))" } | Select-Object -Unique)
    $why = "une seule traduction par mod ; référence choisie : $($ms -join ' ; ')"
    }
    if ($cand[$k] -eq 'ajout') { $e = $addTr[$k]; $e.action = 'ne pas ajouter'; $e.raison = "$($e.raison) ; $why"; $e.etape = $st }
    else { $usedTr.Remove($k); Add-Act $k 'retirer' $st $why }
}
$act | Export-Csv (Join-Path $S 'actions.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
# reference translation of each kept mod (step 8), used by js.ps1 to order the collection
$refOf.Keys | ForEach-Object { [pscustomobject]@{ modId = $_; trId = $refOf[$_].trId; pct = $refOf[$_].pct } } | Export-Csv (Join-Path $S 'references.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
$act | Group-Object etape, action | Sort-Object Name | ForEach-Object { '  {0} : {1}' -f $_.Name, $_.Count }
