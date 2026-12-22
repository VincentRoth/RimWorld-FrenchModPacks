<#
.SYNOPSIS
    Évalue le français embarqué d'un ou plusieurs mods (ou d'une traduction tierce) : couverture, indicateurs,
    échantillon à relire, lignes proposées pour Francais_embarque.csv ; puis inscrit les verdicts relus.

.DESCRIPTION
    Étape 2 (et 3 pour une traduction tierce) de « Intégration d'un nouveau mod » (Methode.md). Lecture seule du
    workshop, du dossier Mods du jeu et du pack ; écrit seulement dans Inventaire\work\ (et dans
    Francais_embarque.csv avec -Verdicts).
    1. Mesure : extraction du mod par l'extracteur dans work\mesures_hors\<packageId> (jamais out\), refaite si le mod
       a été mis à jour depuis, ou avec -Force.
    2. Français à évaluer : celui que le jeu lit (22/12/2026) : dossiers de chargement de la version du jeu
       (LoadFolders.xml, sinon racine + Common + dossier de version), un seul dossier de langue par dossier, fichier
       masqué par un même chemin plus prioritaire écarté ; dossiers conditionnels en complément. Avec -Ref,
       ceux du mod de traduction (dossiers de la version la plus récente de son LoadFolders.xml, ou ceux qui visent
       la cible par IfModActive pour un megapack).
    3. Indicateurs (méthode du constat du 02/12/2026) : textes identiques à l'anglais, mots anglais, vides,
       tutoiement, majuscules de libellés, écarts à Officiel.csv, --check (trop longs, placeholders), guillemets
       droits, ponctuation sans espace. Copie remplie dans <Out>\fill\<id> pour --check (listes du mod recopiées en
       entier). Clés écrites par index par le mod (comps.5.x, stages.0.label) rapprochées des handles de l'extraction
       (colonne clesIndexees de synthese.csv, 22/12/2026).
    4. Échantillon à relire : <Out>\echantillons.txt (N textes les plus longs, N courts au hasard, tous sous 30).
    5. <Out>\registre_propose.csv : lignes au format du registre, qualité « non relue », à compléter.
    Le verdict (bonne / passable / mauvaise) reste une relecture humaine. Une fois décidé, -Verdicts <csv>
    (colonnes packageId;qualite;remarque) l'inscrit dans Francais_embarque.csv : ligne mise à jour si le mod y est,
    sinon ajoutée depuis registre_propose.csv de la même sortie. Relancer ensuite Update-FamilleFrEmbarque.ps1.

.PARAMETER Ids
    packageId des mods évalués, séparés par des virgules (entre guillemets).
.PARAMETER Ref
    Évalue une traduction tierce au lieu du français embarqué : 'cible=packageIdTraduction,…'. Pas de -Verdicts
    dans ce mode (les traductions tierces ne vont pas au registre ; noter le verdict dans Dette.md §4).
.PARAMETER Registre
    Autre registre que Francais_embarque.csv (essai sur une copie).
.EXAMPLE
    .\Inventaire\Test-FrEmbarque.ps1 -Ids 'brrainz.zombieland,lwm.deepstorage'
    .\Inventaire\Test-FrEmbarque.ps1 -Ids 'avius.prisonlabor' -Ref 'avius.prisonlabor=joedox.avius.prisonlabor.fr'
    .\Inventaire\Test-FrEmbarque.ps1 -Out .\Inventaire\work\fr_embarque\2026-12-12 -Verdicts .\verdicts.csv
#>
[CmdletBinding()]
param([string]$Ids, [string]$Ref, [string]$Out, [switch]$Force, [int]$Long = 6, [int]$Short = 4, [int]$Parallel = 4, [string]$Verdicts, [string]$Registre, [switch]$Rapide, [string]$Mesures, [switch]$UseOut)
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot; $pack = Split-Path $here -Parent
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$gm = 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld\Mods'
. (Join-Path $here "Sources.ps1")   # workshop, Mods\ et miroir SteamCMD
$exe = 'D:\Jeux\Rimworld\TranslationExtractTool\bin\Release\net10.0\TranslationExtractor.exe'
$gameVer = [regex]::Match([IO.File]::ReadAllText((Join-Path (Split-Path $gm -Parent) 'Version.txt')), '\d+\.\d+').Value
$mesRoot = if ($Mesures) { $Mesures } else { Join-Path $here 'work\mesures_hors' }
$outRoot = 'D:\Jeux\Rimworld\TranslationExtractTool\out'; $extOf = @{}
$regFile = if ($Registre) { $Registre } else { Join-Path $here 'Francais_embarque.csv' }
$utf8Bom = New-Object System.Text.UTF8Encoding($true)
if (-not $Out) { $Out = Join-Path $here ('work\fr_embarque\' + (Get-Date -Format 'yyyy-MM-dd')) }
$today = Get-Date -Format 'dd/MM/yyyy'

# ---------- inscription des verdicts ----------
if ($Verdicts) {
    $prop = @{}; $pf = Join-Path $Out 'registre_propose.csv'
    if (Test-Path $pf) { foreach ($p in Import-Csv $pf -Delimiter ';' -Encoding UTF8) { $prop[$p.packageId] = $p } }
    $reg = @(Import-Csv $regFile -Delimiter ';' -Encoding UTF8)
    $cols = @($reg[0].PSObject.Properties.Name)
    $byId = @{}; foreach ($r in $reg) { $byId[$r.packageId] = $r }
    $src = "constat du $today (Test-FrEmbarque.ps1 : indicateurs + échantillon de $Long textes longs et $Short courts)"
    $nUp = 0; $nAdd = 0
    foreach ($v in Import-Csv $Verdicts -Delimiter ';' -Encoding UTF8) {
        if ($v.qualite -notin 'bonne', 'passable', 'mauvaise', 'non relue') { Write-Warning "$($v.packageId) : qualité inconnue « $($v.qualite) », ignoré"; continue }
        $p = $prop[$v.packageId]; $r = $byId[$v.packageId]
        if ($r) {
            $r.qualite = $v.qualite; $r.source = $src; $r.dateRelecture = $today; if ($v.remarque) { $r.remarque = $v.remarque }
            if ($p) { $r.couverture = $p.couverture; $r.textes = $p.textes }
            $nUp++
        } elseif ($p) {
            $p.qualite = $v.qualite; $p.source = $src; $p.dateRelecture = $today; $p.remarque = $v.remarque
            $reg += ($p | Select-Object $cols); $nAdd++
        } else { Write-Warning "$($v.packageId) : absent du registre et de $pf, ignoré" }
    }
    [IO.File]::WriteAllLines($regFile, [string[]]($reg | Select-Object $cols | ConvertTo-Csv -Delimiter ';' -NoTypeInformation), $utf8Bom)
    "Francais_embarque.csv : $nUp mis à jour, $nAdd ajoutés ($($reg.Count) lignes). Relancer .\Inventaire\Update-FamilleFrEmbarque.ps1."
    return
}

if (-not $Ids) { throw 'Indiquer -Ids (ou -Verdicts).' }
$idList = @($Ids -split '[,;\s]+' | Where-Object { $_ } | ForEach-Object { $_.ToLowerInvariant() } | Select-Object -Unique)
$refOf = @{}; if ($Ref) { foreach ($p in $Ref -split ',') { $a = $p -split '=', 2; if ($a.Count -eq 2) { $refOf[$a[0].Trim().ToLowerInvariant()] = $a[1].Trim().ToLowerInvariant() } } }

# ---------- dossiers des mods ----------
$inv = Import-Csv (Join-Path $here 'work\inventory.csv') -Delimiter ';' -Encoding UTF8
$row = @{}
foreach ($r in ($inv | Sort-Object @{ e = { $_.actif }; d = $true })) { $k = $r.packageId.ToLowerInvariant(); if (-not $row[$k]) { $row[$k] = $r } }
function Dir-Of($r) { Get-ModDir $r }
$upd = Get-SteamUpdates

# ---------- 1. mesure ----------
New-Item -ItemType Directory -Force $mesRoot, $Out | Out-Null
$todo = @()
foreach ($id in $idList) {
    $r = $row[$id]; if (-not $r) { Write-Warning "$id : absent de work\inventory.csv (lancer New-Inventaire.ps1 -SkipMeasure)"; continue }
    if ($UseOut -and (Test-Path (Join-Path $outRoot "$id\Languages\French"))) { $extOf[$id] = Join-Path $outRoot "$id\Languages\French"; continue }
    $log = Join-Path $mesRoot "$id.log"; $wid = Get-RowWorkshopId $r
    $stale = -not (Test-Path $log) -or -not (Test-Path (Join-Path $mesRoot "$id\Languages\French")) -or ($wid -and $upd[$wid] -and $upd[$wid] -gt (Get-Item $log).LastWriteTime)
    if ($Force -or $stale) { $todo += [pscustomobject]@{ id = $id; dir = (Dir-Of $r) } }
}
if ($todo) {
    if (-not (Test-Path $exe)) { throw "Extracteur introuvable : $exe" }
    Write-Host "Mesure de $($todo.Count) mod(s)..."
    $running = @()
    foreach ($m in $todo) {
        while (@($running | Where-Object { -not $_.HasExited }).Count -ge $Parallel) { Start-Sleep -Milliseconds 500 }
        $o = Join-Path $mesRoot $m.id; if (Test-Path $o) { Remove-Item $o -Recurse -Force }
        $running += Start-Process -FilePath $exe -ArgumentList (@("`"$($m.dir)`"", '--out', "`"$o`"") + $(if ($Rapide) { @('--respect-conditions', '--no-implicit', '--no-touched') } else { @() })) -RedirectStandardOutput (Join-Path $mesRoot "$($m.id).log") -RedirectStandardError (Join-Path $mesRoot "$($m.id).err") -WindowStyle Hidden -PassThru
    }
    while (@($running | Where-Object { -not $_.HasExited }).Count) { Start-Sleep -Milliseconds 500 }
}

# ---------- références ----------
$off = @{}
foreach ($o in Import-Csv (Join-Path $pack 'Officiel.csv') -Delimiter ';' -Encoding UTF8) {
    if ($o.type -eq 'Keyed') { continue }
    $k = "$($o.type)|$($o.champ)|$($o.anglais.ToLowerInvariant())"
    if (-not $off[$k]) { $off[$k] = New-Object System.Collections.Generic.List[string] }
    $off[$k].Add($o.francais)
}
function Norm([string]$s) { ($s -replace '[\u00A0\u202F]', ' ').Trim().ToLowerInvariant() }
function Get-Value($el) {
    if ($el.Name -eq 'rep') { $t = $el.SelectSingleNode('trans'); if ($t) { return $t.InnerText } }
    $lis = @($el.ChildNodes | Where-Object { $_.NodeType -eq 'Element' -and $_.Name -eq 'li' })
    if ($lis.Count) { return ($lis | ForEach-Object { $_.InnerText }) -join ' ¶ ' }
    return $el.InnerText
}
function Get-Key($el) { if ($el.Name -eq 'rep') { $p = $el.SelectSingleNode('path'); if ($p) { return $p.InnerText.Trim() } }; return $el.Name }
function Load-Xml([string]$f) { $x = New-Object System.Xml.XmlDocument; $x.PreserveWhitespace = $true; $x.Load($f); return $x }
# Clés indexées : un mod peut écrire « X.comps.5.namerLabels.0 » ou « X.stages.0.label » là où l'extracteur écrit
# un handle (« X.comps.CompUniqueWeapon.namerLabels.0 », « X.stages.dosed.label »), ou l'inverse. Rapprochement
# niveau par niveau : à un niveau où un nom n'existe que d'un côté (handle d'un côté, index de l'autre), paire
# retenue si les suites de clés ne se recoupent qu'entre ces deux-là (comps : « namerLabels.0 ») ; sinon, par ordre
# (handles dans l'ordre de l'extraction, index croissants), si les deux côtés ont autant d'éléments ou si les index
# du mod sont tous inférieurs au nombre de handles (stades).
function Map-Level([string]$pe, [string]$ps, [string[]]$eK, [string[]]$sK, [hashtable]$res) {
    if (($eK -contains '') -and ($sK -contains '') -and $pe -ne $ps) { $res[$pe] = $ps }
    $eG = [ordered]@{}; $sG = [ordered]@{}
    foreach ($k in $eK) { if ($k -eq '') { continue }; $i = $k.IndexOf('.'); $h = if ($i -lt 0) { $k } else { $k.Substring(0, $i) }; $r = if ($i -lt 0) { '' } else { $k.Substring($i + 1) }; if (-not $eG.Contains($h)) { $eG[$h] = New-Object System.Collections.Generic.List[string] }; $eG[$h].Add($r) }
    foreach ($k in $sK) { if ($k -eq '') { continue }; $i = $k.IndexOf('.'); $h = if ($i -lt 0) { $k } else { $k.Substring(0, $i) }; $r = if ($i -lt 0) { '' } else { $k.Substring($i + 1) }; if (-not $sG.Contains($h)) { $sG[$h] = New-Object System.Collections.Generic.List[string] }; $sG[$h].Add($r) }
    $cat = { param($a, $b) if ($a -eq '') { $b } else { "$a.$b" } }
    $unE = @(); $unS = @()
    foreach ($h in $eG.Keys) { if ($sG.Contains($h)) { Map-Level (& $cat $pe $h) (& $cat $ps $h) $eG[$h].ToArray() $sG[$h].ToArray() $res } else { $unE += $h } }
    foreach ($h in $sG.Keys) { if (-not $eG.Contains($h)) { $unS += $h } }
    if (-not $unE -or -not $unS) { return }
    $isNum = { param($s) $s -match '^\d+$' }
    $eNum = @($unE | Where-Object { & $isNum $_ }); $sNum = @($unS | Where-Object { & $isNum $_ })
    # un seul sens à la fois : handles de l'extraction contre index du mod, ou index de l'extraction contre handles du mod
    if ($sNum.Count -and ($unE.Count - $eNum.Count)) { $A = @($unE | Where-Object { -not (& $isNum $_) }); $B = $sNum; $AG = $eG; $BG = $sG; $aIsE = $true }
    elseif ($eNum.Count -and ($unS.Count - $sNum.Count)) { $A = @($unS | Where-Object { -not (& $isNum $_) }); $B = $eNum; $AG = $sG; $BG = $eG; $aIsE = $false }
    else { return }
    $B = @($B | Sort-Object { [int]$_ })
    $pairs = @{}
    foreach ($a in $A) {
        $cand = @($B | Where-Object { $bb = $_; @($AG[$a] | Where-Object { $BG[$bb] -contains $_ }).Count })
        if ($cand.Count -ne 1) { continue }
        $back = @($A | Where-Object { $aa = $_; @($AG[$aa] | Where-Object { $BG[$cand[0]] -contains $_ }).Count })
        if ($back.Count -eq 1) { $pairs[$a] = $cand[0] }
    }
    $restA = @($A | Where-Object { -not $pairs.ContainsKey($_) }); $usedB = @($pairs.Values); $restB = @($B | Where-Object { $usedB -notcontains $_ })
    if ($restA.Count -and $restB.Count) {
        if ($restA.Count -eq $restB.Count) { for ($i = 0; $i -lt $restA.Count; $i++) { $pairs[$restA[$i]] = $restB[$i] } }
        elseif (-not $pairs.Count -and @($restB | Where-Object { [int]$_ -ge $restA.Count }).Count -eq 0) { foreach ($b in $restB) { $pairs[$restA[[int]$b]] = $b } }
    }
    foreach ($a in $pairs.Keys) {
        $b = $pairs[$a]
        if ($aIsE) { Map-Level (& $cat $pe $a) (& $cat $ps $b) $eG[$a].ToArray() $sG[$b].ToArray() $res }
        else { Map-Level (& $cat $pe $b) (& $cat $ps $a) $eG[$b].ToArray() $sG[$a].ToArray() $res }
    }
}
# Renvoie extraction -> clé du mod pour les clés de l'extraction absentes du mod (par type de def).
function Map-IndexedKeys([string[]]$eKeys, [string[]]$sKeys) {
    $res = @{}; $sHas = New-Object System.Collections.Generic.HashSet[string]; foreach ($k in $sKeys) { [void]$sHas.Add($k) }
    $roots = New-Object System.Collections.Generic.HashSet[string]
    foreach ($k in $eKeys) { if (-not $sHas.Contains($k)) { [void]$roots.Add(($k -split '\.')[0]) } }
    if (-not $roots.Count) { return $res }
    $e = @($eKeys | Where-Object { $roots.Contains(($_ -split '\.')[0]) }); $s = @($sKeys | Where-Object { $roots.Contains(($_ -split '\.')[0]) })
    if ($s.Count) { Map-Level '' '' $e $s $res }
    foreach ($k in @($res.Keys)) { if ($sHas.Contains($k) -or -not $sHas.Contains($res[$k])) { $res.Remove($k) } }
    $res
}
function VerNum([string]$s) { $m = [regex]::Match($s, '(\d+)\.(\d+)'); if ($m.Success) { [int]$m.Groups[1].Value * 100 + [int]$m.Groups[2].Value } else { -1 } }

# Dossiers de chargement d'un mod pour la version du jeu, dans l'ordre de lecture du jeu : priorité la plus haute
# d'abord (dernier <li> de LoadFolders.xml, dossier de version avant la racine), dossiers conditionnels à la fin.
function Load-Order([string]$root) {
    $cur = VerNum $gameVer; $lf = Join-Path $root 'LoadFolders.xml'; $l = @(); $node = $null
    if (Test-Path -LiteralPath $lf) {
        try { $x = Load-Xml $lf } catch { $x = $null }
        if ($x) {
            $vs = @($x.DocumentElement.ChildNodes | Where-Object NodeType -eq 'Element')
            $node = $vs | Where-Object { $n = VerNum $_.Name; $n -ge 0 -and $n -le $cur } | Sort-Object { VerNum $_.Name } -Descending | Select-Object -First 1
            if (-not $node) { $node = $vs | Where-Object { $_.Name -eq 'default' } | Select-Object -First 1 }
        }
    }
    if ($node) {
        foreach ($li in @($node.ChildNodes | Where-Object NodeType -eq 'Element')) {
            $t = $li.InnerText.Trim().Trim('/', '\'); if ($t -eq '.') { $t = '' }
            $p = if ($t) { Join-Path $root $t } else { $root }
            if ((Test-Path -LiteralPath $p) -and @($l | ForEach-Object p) -notcontains $p) { $l += [pscustomobject]@{ p = $p; cond = [bool]@($li.Attributes | Where-Object { $_.Name -like 'IfMod*' }).Count } }
        }
    } else {
        $l += [pscustomobject]@{ p = $root; cond = $false }
        $c = Join-Path $root 'Common'; if (Test-Path -LiteralPath $c) { $l += [pscustomobject]@{ p = $c; cond = $false } }
        $v = Get-ChildItem -LiteralPath $root -Directory | Where-Object { $_.Name -match '^v?\d+\.\d+$' -and (VerNum $_.Name) -le $cur } | Sort-Object { VerNum $_.Name } -Descending | Select-Object -First 1
        if ($v) { $l += [pscustomobject]@{ p = $v.FullName; cond = $false } }
    }
    $base = @($l | Where-Object { -not $_.cond }); [array]::Reverse($base)
    $base + @($l | Where-Object { $_.cond })
}

# Dossiers Languages\French* à lire. Français embarqué : ordre de lecture du jeu (Load-Order), propriété cond.
# Traduction tierce (-Ref) : par ordre de priorité, le premier qui définit une clé l'emporte.
function French-Dirs([string]$root, [string]$target) {
    $roots = @()
    $lf = Join-Path $root 'LoadFolders.xml'
    if ($target -and (Test-Path -LiteralPath $lf)) {
        # traduction tierce : dossiers de la version la plus récente (et ceux qui visent la cible)
        $x = Load-Xml $lf; $best = $null; $bestN = -2; $spec = @(); $gen = @{}
        foreach ($v in @($x.DocumentElement.ChildNodes | Where-Object NodeType -eq 'Element')) {
            $g = @(); foreach ($li in @($v.ChildNodes | Where-Object NodeType -eq 'Element')) {
                $p = Join-Path $root ($li.InnerText.Trim().TrimStart('/', '\'))
                $c = $li.GetAttribute('IfModActive')
                if ($c) { if (@($c -split ',' | ForEach-Object { $_.Trim().ToLowerInvariant() }) -contains $target) { $spec += [pscustomobject]@{ v = (VerNum $v.Name); p = $p } } }
                else { $g += $p } }
            $gen[$v.Name] = $g; $n = VerNum $v.Name; if ($n -gt $bestN) { $bestN = $n; $best = $v.Name }
        }
        $specBest = @($spec | Where-Object { $_.v -eq (@($spec | ForEach-Object v | Measure-Object -Maximum).Maximum) } | ForEach-Object p)
        $roots = $specBest + $(if ($best) { $gen[$best] } else { @() })
    } elseif ($target) {
        $vers = @(Get-ChildItem -LiteralPath $root -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^\d+\.\d+$' } | Sort-Object { VerNum $_.Name } -Descending | ForEach-Object FullName)
        $roots = @($vers | Select-Object -First 1) + @($root) + @($vers | Select-Object -Skip 1)
    } else {
        # français embarqué : un dossier de langue par dossier de chargement, dans l'ordre de lecture du jeu
        $out0 = foreach ($lo in @(Load-Order $root)) {
            $ld = @(Get-ChildItem -LiteralPath (Join-Path $lo.p 'Languages') -Directory -ErrorAction SilentlyContinue)
            $pick = @($ld | Where-Object { $_.Name -like 'French (*' }) + @($ld | Where-Object { $_.Name -eq 'French' }) | Select-Object -First 1
            if ($pick) { [pscustomobject]@{ FullName = $pick.FullName; Name = $pick.Name; cond = $lo.cond } }
        }
        return @($out0)
    }
    $seen = @{}; $dirs = New-Object System.Collections.Generic.List[object]
    foreach ($r0 in $roots) {
        if (-not (Test-Path -LiteralPath $r0)) { continue }
        foreach ($d in @(Get-ChildItem -LiteralPath $r0 -Recurse -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^(French|Fran.ais)' -and $_.Parent.Name -eq 'Languages' } | Sort-Object FullName)) {
            # depuis la racine, ne pas descendre dans les dossiers de version (traités à leur rang)
            if ($r0 -eq $root -and $d.FullName.Substring($root.Length) -match '^\\\d+\.\d+\\') { continue }
            if (-not $seen[$d.FullName]) { $seen[$d.FullName] = 1; $dirs.Add($d) }
        }
    }
    $dirs.ToArray()
}

$reEn = '(?i)\b(the|and|with|your|this|that|will|cannot|can''t|should|which|when|their|from|into|has|have|been|are)\b'
$reTu = '(?i)\b(tu|toi|ton|ta|tes|t''|te)\b'
$reVous = '(?i)\b(vous|votre|vos)\b'
$rePh = '\{[^{}]+\}|\[[A-Za-z_]+\]'
$entries = New-Object System.Collections.Generic.List[object]
$summary = New-Object System.Collections.Generic.List[object]
$proposed = New-Object System.Collections.Generic.List[object]
$sample = New-Object System.Text.StringBuilder
$fillBase = Join-Path $Out 'fill'

foreach ($id in $idList) {
    $r = $row[$id]; if (-not $r) { continue }
    $ext = if ($extOf[$id]) { $extOf[$id] } else { Join-Path $mesRoot "$id\Languages\French" }
    if (-not (Test-Path $ext)) { Write-Warning "$id : extraction absente ou en échec (voir $mesRoot\$id.log/.err)"; continue }
    $tid = $refOf[$id]; $srcRow = $r
    if ($tid) { $srcRow = $row[$tid]; if (-not $srcRow) { Write-Warning "$id : traduction $tid absente de work\inventory.csv"; continue } }
    $frDirs = @(French-Dirs (Dir-Of $srcRow) $(if ($tid) { $id } else { '' }))
    if (-not $frDirs) { Write-Warning "$id : aucun dossier Languages\French trouvé$(if ($tid) { " dans $tid" })"; continue }
    $ship = @{}; $shipKey = @{}; $seenRel = New-Object System.Collections.Generic.HashSet[string]
    foreach ($d in $frDirs) {
        foreach ($f in Get-ChildItem -LiteralPath $d.FullName -Recurse -Filter *.xml -File) {
            $relF = $f.FullName.Substring($d.FullName.Length).TrimStart('\'); $rel = $relF -split '\\'
            if (-not $tid -and -not $d.cond -and -not $seenRel.Add("$($d.Name)\$relF")) { continue }   # masqué par un dossier plus prioritaire
            $type = if ($rel[0] -eq 'DefInjected' -and $rel.Count -ge 3) { $rel[1] } elseif ($rel[0] -eq 'Keyed') { 'Keyed' } else { continue }
            try { $x = Load-Xml $f.FullName } catch { continue }
            $inFile = @{}
            foreach ($el in @($x.DocumentElement.ChildNodes | Where-Object NodeType -eq 'Element')) {
                $k = Get-Key $el; $v = Get-Value $el
                # clé en double : le jeu garde le dernier texte lu, mais la première liste, et la première ligne d'un même fichier Keyed
                $last = -not $tid -and -not $d.cond -and -not ($type -eq 'Keyed' -and $inFile[$k]) -and -not $el.SelectSingleNode('li')
                $inFile[$k] = 1
                if ($last -or -not $ship.ContainsKey("$type|$k")) { $ship["$type|$k"] = $v }
                if ($type -ne 'Keyed' -and ($last -or -not $shipKey.ContainsKey($k))) { $shipKey[$k] = $v }
            }
        }
    }
    # clés indexées (voir Map-IndexedKeys)
    $eByType = @{}; $sByType = @{}
    foreach ($f in Get-ChildItem -LiteralPath $ext -Recurse -Filter *.xml -File) {
        $rel = $f.FullName.Substring($ext.Length).TrimStart('\') -split '\\'; $type = if ($rel[0] -eq 'DefInjected') { $rel[1] } else { 'Keyed' }
        if ($type -eq 'Keyed') { continue }
        try { $x = Load-Xml $f.FullName } catch { continue }
        if (-not $eByType[$type]) { $eByType[$type] = New-Object System.Collections.Generic.List[string] }
        foreach ($el in @($x.DocumentElement.ChildNodes | Where-Object NodeType -eq 'Element')) { $eByType[$type].Add((Get-Key $el)) }
    }
    foreach ($sk in $ship.Keys) { $i = $sk.IndexOf('|'); $ty = $sk.Substring(0, $i); if ($ty -eq 'Keyed') { continue }; if (-not $sByType[$ty]) { $sByType[$ty] = New-Object System.Collections.Generic.List[string] }; $sByType[$ty].Add($sk.Substring($i + 1)) }
    $alias = @{}; $nAlias = 0
    foreach ($ty in $eByType.Keys) { if ($sByType[$ty]) { $m = Map-IndexedKeys $eByType[$ty].ToArray() $sByType[$ty].ToArray(); foreach ($k in $m.Keys) { $alias["$ty|$k"] = "$ty|$($m[$k])"; $nAlias++ } } }    $fillRoot = Join-Path $fillBase "$id\Languages\French"
    if (Test-Path (Join-Path $fillBase $id)) { Remove-Item (Join-Path $fillBase $id) -Recurse -Force }
    $n = 0; $found = 0; $pairs = New-Object System.Collections.Generic.List[object]
    $c = @{ ident = 0; anglais = 0; tu = 0; vous = 0; guill = 0; ponct = 0; maj = 0; offTot = 0; offDiff = 0; ph = 0; vide = 0 }
    foreach ($f in Get-ChildItem -LiteralPath $ext -Recurse -Filter *.xml -File) {
        $relS = $f.FullName.Substring($ext.Length).TrimStart('\'); $rel = $relS -split '\\'
        $type = if ($rel[0] -eq 'DefInjected') { $rel[1] } else { 'Keyed' }
        $x = Load-Xml $f.FullName; $en = $null; $max = 0
        foreach ($node in @($x.DocumentElement.ChildNodes)) {
            if ($node.NodeType -eq 'Comment') {
                $t = $node.Value.Trim()
                if ($t.StartsWith('EN:')) { $en = $t.Substring(3).Trim() } elseif ($t -match 'max=(\d+)') { $max = [int]$Matches[1] }
                continue
            }
            if ($node.NodeType -ne 'Element') { continue }
            $k = Get-Key $node; $n++
            $fr = if ($ship.ContainsKey("$type|$k")) { $ship["$type|$k"] } elseif ($type -ne 'Keyed' -and $shipKey.ContainsKey($k)) { $shipKey[$k] } elseif ($alias.ContainsKey("$type|$k")) { $ship[$alias["$type|$k"]] } else { $null }
            $enTxt = $en; $en = $null; $lim = $max; $max = 0
            if ($null -eq $fr) { continue }
            $found++
            $lis = @($node.ChildNodes | Where-Object { $_.NodeType -eq 'Element' -and $_.Name -eq 'li' })
            if ($node.Name -eq 'rep') { $node.SelectSingleNode('trans').InnerText = $fr }
            elseif ($lis.Count) {
                # liste du mod recopiée en entier (elle peut avoir plus ou moins d'éléments que l'anglais : règles accordées au genre…)
                $parts = @($fr -split ' ¶ ')
                for ($i = 0; $i -lt [Math]::Min($lis.Count, $parts.Count); $i++) { $lis[$i].InnerText = $parts[$i] }
                for ($i = $parts.Count; $i -lt $lis.Count; $i++) { $pv = $lis[$i].PreviousSibling; if ($pv -and $pv.NodeType -eq 'Whitespace') { [void]$node.RemoveChild($pv) }; [void]$node.RemoveChild($lis[$i]) }
                $last = $lis[[Math]::Min($lis.Count, $parts.Count) - 1]; $ws = $last.PreviousSibling
                for ($i = $lis.Count; $i -lt $parts.Count; $i++) {
                    $li = $last.CloneNode($false); $li.InnerText = $parts[$i]
                    $after = $last
                    if ($ws -and $ws.NodeType -eq 'Whitespace') { $w = $ws.CloneNode($false); [void]$node.InsertAfter($w, $last); $after = $w }
                    [void]$node.InsertAfter($li, $after); $last = $li
                }
            }
            else { $node.InnerText = $fr }
            if (-not $enTxt) { continue }
            $frT = $fr.Trim(); $enT = $enTxt.Trim()
            if ($lis.Count -eq 0) { $pairs.Add([pscustomobject]@{ k = $k; en = $enT; fr = $frT }) }
            $issues = @()
            $field = ($k -split '\.')[-1] -replace '-\d+$', ''
            if ($frT -eq '' -and $enT -ne '') { $issues += 'vide'; $c.vide++ }
            elseif ($frT -ceq $enT -and $enT -match '[A-Za-z]{3,}' -and ($enT -replace $rePh, '') -match '[a-z]{3,}') { $issues += 'identique à l''anglais'; $c.ident++ }
            elseif ([regex]::Matches($frT, $reEn).Count -ge 2) { $issues += 'mots anglais'; $c.anglais++ }
            if ($frT -match $reTu) { $c.tu++; $issues += 'tutoiement' }
            if ($frT -match $reVous) { $c.vous++ }
            if ($frT -match '"|“|”') { $c.guill++ }
            if ($frT -match '[^\s\u00A0\u202F:/{}\d][:;!?](\s|$)') { $c.ponct++ }
            if ($type -ne 'Keyed' -and $field -match '^label(Short|Noun|Plural|Female|Male)?$' -and $enT -cmatch '^[a-z]' -and $frT -cmatch '^\p{Lu}') { $c.maj++; $issues += 'majuscule' }
            $miss = @(@([regex]::Matches($enT, '\{\d+\}') | ForEach-Object Value | Sort-Object -Unique) | Where-Object { $frT -notlike "*$_*" })
            if ($miss.Count) { $c.ph++; $issues += "placeholder absent $($miss -join ' ')" }
            if ($type -ne 'Keyed') {
                $ok = $off["$type|$field|$($enT.ToLowerInvariant())"]
                if ($ok) { $c.offTot++; if (-not (@($ok | ForEach-Object { Norm $_ }) -contains (Norm $frT))) { $c.offDiff++; $issues += "écart officiel : $($ok[0])" } }
            }
            if ($lim -gt 0 -and $frT.Length -gt $lim * 1.3 -and $frT.Length - $lim -ge 6) { $issues += "long $($frT.Length)/$lim" }
            if ($issues.Count) { $entries.Add([pscustomobject]@{ mod = $id; type = $type; cle = $k; anglais = $enT; francais = $frT; constats = $issues -join ' ; ' }) }
        }
        $dst = Join-Path $fillRoot $relS; New-Item -ItemType Directory -Force (Split-Path $dst) | Out-Null
        $x.Save($dst)
    }
    $chk = (& $exe --check $fillRoot 2>&1 | Out-String)
    $global:LASTEXITCODE = 0   # --check renvoie 1 dès qu'il trouve un TODO ou un texte trop long : constat attendu ici, lu dans $chk, pas une erreur du script
    [IO.File]::WriteAllText((Join-Path $Out "check_$id.txt"), $chk, $utf8Bom)
    $nLong = 0; $phMiss = 0
    $mm = [regex]::Match($chk, '(\d+) trop longues, (\d+) placeholders manquants'); if ($mm.Success) { $nLong = [int]$mm.Groups[1].Value; $phMiss = [int]$mm.Groups[2].Value }
    $pct = if ($n) { [math]::Floor(100.0 * $found / $n) } else { 0 }
    $summary.Add([pscustomobject][ordered]@{
        mod = $id; nom = $r.nom; clesIndexees = $nAlias; francaisDe = $(if ($tid) { "$($srcRow.nom) ($tid)" } else { 'embarqué' }); entrees = $n; trouvees = $found; couverture = "$pct %"
        identiques = $c.ident; motsAnglais = $c.anglais; vides = $c.vide; tutoiement = $c.tu; vouvoiement = $c.vous; majusculesLabel = $c.maj
        ecartsOfficiel = "$($c.offDiff)/$($c.offTot)"; tropLongues = $nLong; placeholdersCheck = $phMiss; placeholdersNumAbsents = $c.ph
        guillemetsDroits = $c.guill; ponctuationSansEspace = $c.ponct })
    # échantillon : les plus longs, des courts au hasard, tous si moins de 30
    $all = $pairs.ToArray()
    if ($all.Count -lt 30) { $sel = $all } else {
        $sel = New-Object System.Collections.Generic.List[object]
        foreach ($p in @($all | Sort-Object { $_.en.Length } -Descending | Select-Object -First $Long)) { $sel.Add($p) }
        $shorts = @($all | Where-Object { $_.en.Length -lt 40 })
        if ($shorts.Count) { foreach ($p in @($shorts | Get-Random -Count ([Math]::Min($Short, $shorts.Count)))) { $sel.Add($p) } }
    }
    [void]$sample.AppendLine("=== $id : $($r.nom) ($found/$n, $pct %$(if ($tid) { ", traduction $tid" }))")
    foreach ($p in ($sel | Select-Object -Unique -Property k, en, fr)) {
        $e = if ($p.en.Length -gt 400) { $p.en.Substring(0, 400) + '…' } else { $p.en }
        $f2 = if ($p.fr.Length -gt 400) { $p.fr.Substring(0, 400) + '…' } else { $p.fr }
        [void]$sample.AppendLine("[$($p.k)] EN: $e"); [void]$sample.AppendLine("    FR: $f2")
    }
    if (-not $tid) {
        $url = ''; try { [xml]$ab = [IO.File]::ReadAllText((Join-Path (Dir-Of $r) 'About\About.xml')); $url = ([string]$ab.ModMetaData.url).Trim() } catch { }
        $depot = if ($url -match '^https?://(www\.)?(github|gitlab|codeberg)\.\w+/[^/]+/[^/#?]+') { $Matches[0] } else { '' }
        $packState = if ($r.actif -eq '1') { "à préciser (actif : statut de Inventaire_mods.csv)" } elseif ($pct -ge 95) { 'hors inventaire' } else { "hors inventaire (FR embarqué $pct %, à traduire si ajouté au pack)" }
        $proposed.Add([pscustomobject][ordered]@{ packageId = $id; nom = $r.nom; workshop = $(Get-RowWorkshopId $r); actif = $(if ($r.actif -eq '1') { 'oui' } else { 'non' })
            couverture = "$pct %"; textes = "$found/$n"; qualite = 'non relue'; source = ''; dateRelecture = ''; pack = $packState; famille = ''; depot = $depot; pr = ''; remarque = '' })
    }
    Write-Host ('{0,-45} {1,5}/{2,-5} {3,4} %{4}' -f $id, $found, $n, $pct, $(if ($nAlias) { "  ($nAlias clés rapprochées d'une clé indexée)" } else { '' }))
}
$summary | Export-Csv (Join-Path $Out 'synthese.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
$entries | Export-Csv (Join-Path $Out 'entrees_signalees.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
if ($proposed.Count) { $proposed | Export-Csv (Join-Path $Out 'registre_propose.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8 }
[IO.File]::WriteAllText((Join-Path $Out 'echantillons.txt'), $sample.ToString(), $utf8Bom)
"Sortie : $Out (synthese.csv, entrees_signalees.csv, echantillons.txt, check_<id>.txt$(if ($proposed.Count) { ', registre_propose.csv' }))"
'Relire echantillons.txt, puis inscrire les verdicts : -Out <même dossier> -Verdicts <csv packageId;qualite;remarque>.'
