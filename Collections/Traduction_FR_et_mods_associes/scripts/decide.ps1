$ErrorActionPreference = 'Stop'
$S = Split-Path -Parent $MyInvocation.MyCommand.Path
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$a = @(Import-Csv (Join-Path $S 'analyse.csv') -Delimiter ';' -Encoding UTF8)
$byId = @{}; foreach ($r in $a) { $byId[$r.id] = $r }
function VerNum([string]$s) { $m = [regex]::Match($s, '(\d+)\.(\d+)'); if ($m.Success) { [int]$m.Groups[1].Value * 100 + [int]$m.Groups[2].Value } else { -1 } }
$reDead = '(?i)deprecated|obsolete|abandoned|outdated|stop maintenance|development ceased|discontinued|\[old\]|\(old\)|legacy version'

# read a workshop mod's About (for replacements that are outside the collection)
function About-Of([string]$id) {
    $f = Join-Path $ws "$id\About\About.xml"; if (-not (Test-Path -LiteralPath $f)) { return $null }
    $x = New-Object System.Xml.XmlDocument; try { $x.Load($f) } catch { return $null }
    $md = $x.SelectSingleNode('/ModMetaData')
    $vs = @($md.SelectNodes('supportedVersions/li') | ForEach-Object { $_.InnerText.Trim() })
    [pscustomobject]@{ pid = ([string]$md.packageId).Trim().ToLowerInvariant(); nom = ([string]$md.name).Trim(); max = (@($vs | ForEach-Object { VerNum $_ }) | Measure-Object -Maximum).Maximum }
}

$res = foreach ($m in $a | Where-Object type -eq 'mod') {
    $v = VerNum $m.maxVer
    $etat = if ($v -ge 107 -or $m.nvw17) { '1.7' } elseif ($v -eq 106) { '1.6' } elseif ($m.local -eq 'non') { 'inconnu' } else { '<=1.5' }
    $dead = if ($m.titre -match $reDead -or $m.nom -match $reDead) { 'oui' } else { '' }
    $rep = ''; $repNom = ''; $repEtat = ''; $repDans = ''; $repLocal = ''; $trOk = ''
    if ($m.utiId -and $m.utiId -ne $m.id) {
        $rep = $m.utiId; $repNom = $m.utiNom
        $repDans = if ($byId[$rep]) { 'oui' } else { 'non' }
        $ab = About-Of $rep
        $repLocal = if ($ab) { 'oui' } else { 'non' }
        $mx = if ($ab) { $ab.max } else { (@($m.utiVersions -split ',' | ForEach-Object { VerNum $_ }) | Measure-Object -Maximum).Maximum }
        $repEtat = if ($mx -ge 107) { '1.7' } elseif ($mx -eq 106) { '1.6' } else { '<=1.5' }
        # does a paired translation target the replacement's packageId?
        $rpid = if ($ab) { $ab.pid } else { $m.utiPid }
        $trs = @($m.paires -split ',' | Where-Object { $_ -and $byId[$_] -and $byId[$_].type -eq 'traduction' })
        $trOk = if (-not $trs.Count) { 'pas de traduction' } elseif ($rpid -and @($trs | Where-Object { ",$($byId[$_].ciblesPid)," -like "*,$rpid,*" }).Count) { 'oui' } elseif ($rpid -and $rpid -eq $m.packageId.ToLowerInvariant()) { 'oui (même packageId)' } else { 'non' }
    }
    $trList = @($m.paires -split ',' | Where-Object { $_ -and $byId[$_] -and $byId[$_].type -eq 'traduction' })
    [pscustomobject][ordered]@{
        id = $m.id; titre = $m.titre; auteur = $m.auteur; packageId = $m.packageId; maxVer = $m.maxVer; nvw17 = $m.nvw17; dll = $m.dll; majSteam = $m.majSteam
        etat = $etat; abandonTitre = $dead; remplacant = $rep; remplacantNom = $repNom; remplacantEtat = $repEtat; remplacantDansCollection = $repDans; remplacantLocal = $repLocal; traductionCompatible = $trOk
        traductions = ($trList -join ','); traductionsTitres = (@($trList | ForEach-Object { $byId[$_].titre + ' (' + $byId[$_].maxVer + ')' }) -join ' | ')
    }
}
$res | Export-Csv (Join-Path $S 'decisions_mods.csv') -Delimiter ';' -NoTypeInformation -Encoding UTF8
'état :'; $res | Group-Object etat | ForEach-Object { '  {0} : {1} (abandon au titre {2}, avec remplaçant {3})' -f $_.Name, $_.Count, @($_.Group | Where-Object abandonTitre).Count, @($_.Group | Where-Object remplacant).Count }
'remplaçants : '; $res | Where-Object remplacant | Group-Object { "$($_.etat) -> $($_.remplacantEtat), dans collection $($_.remplacantDansCollection), local $($_.remplacantLocal), trad $($_.traductionCompatible)" } | Sort-Object Name | ForEach-Object { '  {0} : {1}' -f $_.Name, $_.Count }
'1.6 : '; $res | Where-Object etat -eq '1.6' | Group-Object { "dll $($_.dll), maj " + $(if ($_.majSteam -ge '2026-10') { 'après 1.7' } else { 'avant 1.7' }) } | ForEach-Object { '  {0} : {1}' -f $_.Name, $_.Count }
