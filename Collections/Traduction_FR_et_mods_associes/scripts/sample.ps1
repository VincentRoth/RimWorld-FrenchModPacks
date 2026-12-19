$ErrorActionPreference = 'Stop'
$pack = 'D:\Jeux\Rimworld\Dibolic_FrenchModsPack'
$C = Join-Path $pack 'Collections\Traduction_FR_et_mods_associes'
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$mes = Join-Path $pack 'Inventaire\work\mesures_collection'
$megas = @('2789325791', '3848098956')
$exp = @{}; foreach ($m in [regex]::Matches((Get-Content (Join-Path $C 'collection_TraductionFR.js') -Raw -Encoding UTF8), '\["(\d+)", "((?:[^"\\]|\\.)*)"\]')) { $exp[$m.Groups[1].Value] = $m.Groups[2].Value }
$cov = Import-Csv (Join-Path $C 'couverture.csv') -Delimiter ';' -Encoding UTF8
$reg = @{}; Import-Csv (Join-Path $pack 'Inventaire\Francais_embarque.csv') -Delimiter ';' -Encoding UTF8 | ForEach-Object { $reg[$_.packageId] = $_ }

$nb = "[$([char]0xA0)$([char]0x202F)]"; $qq = "[$([char]0xAB)$([char]0xBB)$([char]0x201C)$([char]0x201D)]"; $ap = [string][char]0x2019
function Norm([string]$s) { ($s -replace $nb, ' ' -replace '\s+', ' ' -replace $qq, [string][char]34 -replace $ap, [string][char]39).Trim() }
function Get-Value($el) {
    if ($el.Name -eq 'rep') { $t = $el.SelectSingleNode('trans'); if ($t) { return $t.InnerText } }
    $lis = @($el.ChildNodes | Where-Object { $_.NodeType -eq 'Element' -and $_.Name -eq 'li' })
    if ($lis.Count) { return ($lis | ForEach-Object { $_.InnerText }) -join ' ¶ ' }
    return $el.InnerText
}
function Get-Key($el) { if ($el.Name -eq 'rep') { $p = $el.SelectSingleNode('path'); if ($p) { return $p.InnerText.Trim() } }; return $el.Name }
function Load-Xml([string]$f) { $x = New-Object System.Xml.XmlDocument; $x.PreserveWhitespace = $true; $x.Load($f); return $x }
function VerNum([string]$s) { $m = [regex]::Match($s, '(\d+)\.(\d+)'); if ($m.Success) { [int]$m.Groups[1].Value * 100 + [int]$m.Groups[2].Value } else { -1 } }
function French-Dirs([string]$root, [string]$target) {
    $roots = @()
    $lf = Join-Path $root 'LoadFolders.xml'
    if ($target -and (Test-Path -LiteralPath $lf)) {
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
    } else {
        $vers = @(Get-ChildItem -LiteralPath $root -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^\d+\.\d+$' } | Sort-Object { VerNum $_.Name } -Descending | ForEach-Object FullName)
        $roots = @($vers | Select-Object -First 1) + @($root) + @($vers | Select-Object -Skip 1)
    }
    $seen = @{}; $dirs = New-Object System.Collections.Generic.List[object]
    foreach ($r0 in $roots) {
        if (-not (Test-Path -LiteralPath $r0)) { continue }
        foreach ($d in @(Get-ChildItem -LiteralPath $r0 -Recurse -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^(French|Fran.ais)' -and $_.Parent.Name -eq 'Languages' } | Sort-Object FullName)) {
            if ($r0 -eq $root -and $d.FullName.Substring($root.Length) -match '^\\\d+\.\d+\\') { continue }
            if (-not $seen[$d.FullName]) { $seen[$d.FullName] = 1; $dirs.Add($d) }
        }
    }
    $dirs.ToArray()
}
function Load-Map($dirs) {
    $m = @{}
    foreach ($d in $dirs) {
        foreach ($f in Get-ChildItem -LiteralPath $d.FullName -Recurse -Filter *.xml -File) {
            $rel = $f.FullName.Substring($d.FullName.Length).TrimStart('\') -split '\\'
            $type = if ($rel[0] -eq 'DefInjected' -and $rel.Count -ge 3) { $rel[1] } elseif ($rel[0] -eq 'Keyed') { 'Keyed' } else { continue }
            try { $x = Load-Xml $f.FullName } catch { continue }
            foreach ($el in @($x.DocumentElement.ChildNodes | Where-Object NodeType -eq 'Element')) {
                $k = "$type|$(Get-Key $el)"; if (-not $m.ContainsKey($k)) { $m[$k] = Get-Value $el }
            }
        }
    }
    $m
}
$sampleMods = @('mlie.rimworldspartanfoundry','mlie.spartanfoundrywarcraft','mlie.sdluciferiumproduction','mlie.showmeyourhands','mlie.recyclethis','mlie.pulsefireturret','mlie.variousspaceshipchunk','mlie.roadsoftherim','mlie.thewitchertrials','mlie.syrharvestyield','mlie.srrealisticoregeneration','mlie.recipeicons','mlie.areaunlocker','mlie.biosculptingplus','mlie.apexrimworldlegends','dubwise.dubsskylights','ganja.dropinventory','mlie.centralizedclimatecontrol','mlie.lootboxes','mlie.psreconditioningpod','mlie.largefactionbases','mlie.croprotation','mlie.expandedroofing')
$sb = New-Object System.Text.StringBuilder
foreach ($p in $cov) {
    if ($sampleMods -notcontains $p.mod -or -not $exp.ContainsKey($p.trId) -or $exp[$p.trId] -match 'Combat Extended|Work Tab') { continue }
    $emb = Load-Map (French-Dirs (Join-Path $ws $p.modId) ''); $tr = Load-Map (French-Dirs (Join-Path $ws $p.trId) $p.mod)
    $ks = @($tr.Keys | Where-Object { $emb.ContainsKey($_) -and (Norm $emb[$_]) -ne (Norm $tr[$_]) } | Sort-Object { $tr[$_].Length } -Descending | Select-Object -First 3)
    [void]$sb.AppendLine("=== $($p.mod)")
    foreach ($k in $ks) { $a = $emb[$k]; $b = $tr[$k]; if ($a.Length -gt 220) { $a = $a.Substring(0,220) + '…' }; if ($b.Length -gt 220) { $b = $b.Substring(0,220) + '…' }; [void]$sb.AppendLine("[$k]`n  INT: $a`n  TRA: $b") }
}
[IO.File]::WriteAllText((Join-Path $PSScriptRoot 'diff_sample.txt'), $sb.ToString(), (New-Object Text.UTF8Encoding $true))
