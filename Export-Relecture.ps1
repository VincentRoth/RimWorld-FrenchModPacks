<#
.SYNOPSIS
    Écrit une feuille de relecture : anglais et français côte à côte, seulement pour les textes nouveaux ou modifiés.

.DESCRIPTION
    Compare les fichiers actuels de TranslationExtractTool\out à un état antérieur du dépôt git de out (par défaut
    le dernier commit : le travail pas encore commité) et retient les entrées traduites :
      - nouveau         : la clé n'existait pas, ou était encore à TODO ;
      - français modifié: même clé, autre texte français ;
      - anglais modifié : le commentaire EN: a changé (l'ancienne traduction est peut-être fausse).
    Une liste (<li>) est comparée élément par élément. Les fichiers de mots (Strings\*.txt) et les variantes
    (Variantes\<mod>) sont compris. Les entrées à TODO et les commentaires OBSOLETE sont ignorés.

    La feuille a trois parties, dans l'ordre de relecture (Methode.md, étape « Relecture face à l'anglais ») :
      1. LONGS  : anglais ou français de plus de 60 caractères (-MinLength) ;
      2. AUTO   : textes courts recopiés automatiquement (officiel, mémoire de traduction, clé renommée) ;
      3. COURTS : les autres, une ligne par texte : ne s'arrêter que sur ceux dont le sens dépend du contexte.
    Lecture seule de out ; écrit seulement la feuille (Inventaire\work\relecture\, ignoré par git).

.PARAMETER Only
    packageId à relire (liste entre guillemets). Sans lui : tous les mods de out touchés depuis -Since.

.PARAMETER Since
    État de référence : commit, tag ou HEAD~1 (défaut HEAD). Après le commit de out, utiliser -Since HEAD~1.

.PARAMETER All
    Prend toutes les entrées traduites des mods de -Only, sans comparer (relecture complète d'un mod).

.PARAMETER MinLength
    Longueur à partir de laquelle un texte est « long » (défaut 60).

.PARAMETER Sample
    Garde N textes longs tirés au hasard (très gros mod : 300, puis le reste si plus de 2 % sont fautifs). Les
    parties AUTO et COURTS ne sont pas réduites. -Seed fixe le tirage (défaut 1) : même tirage si on relance.

.PARAMETER Skip
    Avec -Sample : ignore les N premiers textes du tirage. -Sample 300 puis -Sample 100000 -Skip 300 donne le reste.

.PARAMETER To
    Fichier écrit (défaut Inventaire\work\relecture\Relecture_<date et heure>.txt).

.EXAMPLE
    .\Export-Relecture.ps1
    .\Export-Relecture.ps1 -Only 'sarg.alphabees,vanillaexpanded.vwe' -Since HEAD~1
    .\Export-Relecture.ps1 -Only 'torann.arimworldofmagic' -All -Sample 300
#>
[CmdletBinding()]
param(
    [string[]]$Only,
    [string]$Since = 'HEAD',
    [switch]$All,
    [int]$MinLength = 60,
    [int]$Sample = 0,
    [int]$Skip = 0,
    [int]$Seed = 1,
    [string]$OutRoot,
    [string]$To
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $OutRoot) { $OutRoot = Join-Path (Split-Path $root -Parent) 'TranslationExtractTool\out' }
$OutRoot = (Resolve-Path $OutRoot).Path.TrimEnd('\')
if (-not $To) { $To = Join-Path $root ('Inventaire\work\relecture\Relecture_{0}.txt' -f (Get-Date -Format 'yyyy-MM-dd_HHmm')) }
$ids = @($Only | ForEach-Object { $_ -split '[,;]' } | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ })
if ($All -and -not $ids.Count) { throw '-All demande -Only (tout out serait relu).' }
foreach ($id in $ids) { if (-not (Test-Path (Join-Path $OutRoot $id))) { throw "Mod absent de out : $id" } }

# ---------- git (read only). Started directly: PowerShell 5.1 would decode the UTF-8 output with the console code page
function Invoke-Git([string]$arguments) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo 'git', ('-c safe.directory=* -c core.quotepath=false -C "' + $OutRoot + '" ' + $arguments)
    $psi.UseShellExecute = $false; $psi.RedirectStandardOutput = $true; $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true; $psi.StandardOutputEncoding = [Text.Encoding]::UTF8
    $p = [Diagnostics.Process]::Start($psi)
    $errTask = $p.StandardError.ReadToEndAsync()
    $text = $p.StandardOutput.ReadToEnd(); $p.WaitForExit()
    if ($p.ExitCode -ne 0) { throw "git $arguments : $($errTask.Result)" }
    return $text
}

# previous state of the files: one git process for all (one per file takes 0.3 to 2 s each)
$script:cat = $null
function Read-Old([string]$path) {
    if (-not $script:cat) {
        $psi = New-Object System.Diagnostics.ProcessStartInfo 'git', ('-c safe.directory=* -C "' + $OutRoot + '" cat-file --batch')
        $psi.UseShellExecute = $false; $psi.RedirectStandardInput = $true; $psi.RedirectStandardOutput = $true; $psi.RedirectStandardError = $true; $psi.CreateNoWindow = $true
        $script:cat = [Diagnostics.Process]::Start($psi); $script:cat.BeginErrorReadLine()
    }
    $ask = [Text.Encoding]::UTF8.GetBytes("${Since}:$path`n")
    $in = $script:cat.StandardInput.BaseStream; $in.Write($ask, 0, $ask.Length); $in.Flush()
    $io = $script:cat.StandardOutput.BaseStream
    $head = New-Object Text.StringBuilder
    while (($c = $io.ReadByte()) -ne 10) { if ($c -lt 0) { throw "git cat-file s'est arrêté ($path)" }; [void]$head.Append([char]$c) }
    if ($head.ToString() -notmatch ' blob (\d+)$') { throw "git cat-file : $head" }
    $size = [int]$Matches[1]; $buf = New-Object byte[] ($size + 1); $got = 0   # + 1: line feed after the content
    while ($got -le $size) { $r = $io.Read($buf, $got, $size + 1 - $got); if ($r -le 0) { throw "git cat-file : lecture coupée ($path)" }; $got += $r }
    return [Text.Encoding]::UTF8.GetString($buf, 0, $size)
}

# ---------- files to read (path relative to out, with /)
$wanted = '^[^/]+/(?:Variantes/[^/]+/)?Languages/French/.+\.(?:xml|txt)$'
$old = @{}   # path -> file exists in the reference state
if ($All) {
    $files = foreach ($id in $ids) { Get-ChildItem (Join-Path $OutRoot $id) -Recurse -File -Include *.xml, *.txt | ForEach-Object { $_.FullName.Substring($OutRoot.Length + 1).Replace('\', '/') } }
} else {
    try { $null = Invoke-Git "rev-parse --verify --quiet $Since^{commit}" } catch { throw "État de référence introuvable dans le dépôt de out : $Since" }
    $spec = if ($ids.Count) { ' -- ' + (($ids | ForEach-Object { '"' + $_ + '"' }) -join ' ') } else { '' }
    $files = foreach ($l in ((Invoke-Git "diff --no-renames --name-status $Since$spec") -split '\n')) {
        if ($l -match '^([AMT])\t(.+?)\r?$') { if ($Matches[1] -ne 'A') { $old[$Matches[2]] = 1 }; $Matches[2] }
    }
    $files = @($files) + @((Invoke-Git "ls-files --others --exclude-standard$spec") -split '\r?\n' | Where-Object { $_ })
}
$files = @($files | Where-Object { $_ -and $_ -match $wanted } | Sort-Object -Unique)

# ---------- entries of a file: key (key[n] for a list item) -> en, fr, notes
# Parsed in C#: the same loop in PowerShell takes 45 s on a big mod (7,000 entries), twice per file.
Add-Type -TypeDefinition @'
using System; using System.Collections.Generic; using System.Net; using System.Text.RegularExpressions;
public class RelectureEntry { public string en = "", fr = "", auto = "", ctx = "", warn = ""; }
public static class RelectureParser {
    static readonly Regex Token = new Regex(@"<!--(?<c>[\s\S]*?)-->|<(?<k>[A-Za-z_][\w.\-]*)>(?<v>[^<]*)</\k<k>>|</(?<z>[A-Za-z_][\w.\-]*)>|<(?<o>[A-Za-z_][\w.\-]*)>", RegexOptions.Compiled);
    static readonly Regex Li = new Regex(@"<li>([\s\S]*?)</li>", RegexOptions.Compiled);
    static readonly Regex Word = new Regex(@"^\s*(?<fr>[^/\s].*?)\s*//\s*EN:\s*(?<en>.+?)\s*$", RegexOptions.Compiled);
    static RelectureEntry Make(RelectureEntry note, string en, string fr) {
        return new RelectureEntry { en = WebUtility.HtmlDecode(en), fr = WebUtility.HtmlDecode(fr), auto = note.auto, ctx = note.ctx, warn = note.warn };
    }
    static string After(string c) { return c.Substring(c.IndexOf(':') + 1).Trim(); }
    public static Dictionary<string, RelectureEntry> Parse(string text, bool words) {
        var e = new Dictionary<string, RelectureEntry>(StringComparer.Ordinal);
        if (words) {
            foreach (var line in text.Split('\n')) { var w = Word.Match(line); if (w.Success) e[w.Groups["en"].Value] = new RelectureEntry { en = w.Groups["en"].Value, fr = w.Groups["fr"].Value }; }
            return e;
        }
        var note = new RelectureEntry(); string open = null; var items = new List<string>();
        foreach (Match m in Token.Matches(text)) {
            if (m.Groups["c"].Success) {
                string c = m.Groups["c"].Value.Trim();
                if (open != null) continue;
                if (c.StartsWith("EN:")) note = new RelectureEntry { en = After(c) };
                else if (c.StartsWith("Contexte")) note.ctx = After(c);
                else if (c.StartsWith("Auto")) note.auto = c;
                else if (c.StartsWith("ATTENTION")) note.warn = c;
            } else if (m.Groups["k"].Success) {
                if (m.Groups["k"].Value == "li") { items.Add(m.Groups["v"].Value); continue; }
                e[m.Groups["k"].Value] = Make(note, note.en, m.Groups["v"].Value); note = new RelectureEntry(); open = null;
            } else if (m.Groups["o"].Success) { if (m.Groups["o"].Value != "LanguageData") { open = m.Groups["o"].Value; items.Clear(); } }
            else if (open != null && m.Groups["z"].Value == open) {
                var ens = new List<string>(); foreach (Match x in Li.Matches(note.en)) ens.Add(x.Groups[1].Value);
                for (int i = 0; i < items.Count; i++) {
                    // a list whose number of items differs (split for agreement) cannot be paired: whole English on the first item
                    string en = ens.Count == items.Count ? ens[i] : i == 0 ? "(liste de " + ens.Count + " éléments en anglais, " + items.Count + " en français) " + string.Join(" ¶ ", ens.ToArray()) : "(liste, voir l'élément 0)";
                    e[open + "[" + i + "]"] = Make(note, en, items[i]);
                }
                open = null; note = new RelectureEntry();
            }
        }
        return e;
    }
}
'@
function Get-Entries([string]$text, [string]$path) { return , [RelectureParser]::Parse($text, $path.EndsWith('.txt')) }

# ---------- comparison
$rows = New-Object System.Collections.Generic.List[object]
foreach ($path in $files) {
    $now = Get-Entries ([IO.File]::ReadAllText((Join-Path $OutRoot $path.Replace('/', '\')), [Text.Encoding]::UTF8)) $path
    $was = if ($old[$path]) { Get-Entries (Read-Old $path) $path } else { $null }
    $mod = $path.Substring(0, $path.IndexOf('/'))
    $short = $path -replace '^[^/]+/', '' -replace 'Languages/French/', ''
    foreach ($k in $now.Keys) {
        $n = $now[$k]
        if ($n.fr.Trim() -in '', 'TODO') { continue }
        $why = 'nouveau'; $before = ''
        if ($All) { $why = '' }
        elseif ($was -and $was.ContainsKey($k)) {
            $w = $was[$k]
            if ($w.fr.Trim() -ne 'TODO') {
                $frSame = $w.fr -ceq $n.fr; $enSame = $w.en -ceq $n.en
                if ($frSame -and $enSame) { continue }
                if (-not $enSame) { $why = if ($frSame) { 'anglais modifié, français inchangé' } else { 'anglais et français modifiés' }; $before = 'EN avant : ' + $w.en }
                else { $why = 'français modifié'; $before = 'FR avant : ' + $w.fr }
            }
        }
        $part = if ($n.en.Length -gt $MinLength -or $n.fr.Length -gt $MinLength) { 'long' } elseif ($n.auto) { 'auto' } else { 'court' }
        $rows.Add([pscustomobject]@{ mod = $mod; file = $short; key = $k; why = $why; before = $before; part = $part; n = $n })
    }
}
if ($script:cat) { $script:cat.StandardInput.Close(); $script:cat.WaitForExit() }
$long = @($rows | Where-Object { $_.part -eq 'long' }); $auto = @($rows | Where-Object { $_.part -eq 'auto' }); $courts = @($rows | Where-Object { $_.part -eq 'court' })
$nLong = $long.Count
if ($Sample -gt 0 -and $nLong) {
    # one draw over everything, then cut: -Skip continues the same draw
    $rnd = New-Object Random $Seed
    $order = @(0..($nLong - 1) | ForEach-Object { [pscustomobject]@{ i = $_; r = $rnd.NextDouble() } } | Sort-Object r | Select-Object -Skip $Skip -First $Sample | Sort-Object i)
    $long = @($order | ForEach-Object { $long[$_.i] })
}

# ---------- sheet
$sb = New-Object Text.StringBuilder
function Add-Line([string]$s) { [void]$sb.AppendLine($s) }
function Add-Full($r) {
    Add-Line ("[{0}] {1} : {2}{3}" -f $r.mod, $r.file, $r.key, $(if ($r.why) { " ($($r.why))" }))
    if ($r.n.ctx) { Add-Line ('   Contexte : ' + $r.n.ctx) }
    if ($r.n.warn) { Add-Line ('   ' + $r.n.warn) }
    if ($r.n.auto) { Add-Line ('   ' + $r.n.auto) }
    if ($r.before) { Add-Line ('   ' + $r.before) }
    Add-Line ('   EN ' + $(if ($r.n.en) { $r.n.en } else { "(pas d'anglais dans le fichier)" })); Add-Line ('   FR ' + $r.n.fr); Add-Line ''
}
Add-Line ("Relecture face à l'anglais, {0}. Référence : {1}." -f (Get-Date -Format 'dd/MM/yyyy HH:mm'), $(if ($All) { 'toutes les entrées' } else { $Since }))
Add-Line ("{0} textes longs{1}, {2} courts recopiés automatiquement, {3} autres courts." -f $nLong, $(if ($long.Count -ne $nLong) { " (tirage de $($long.Count))" }), $auto.Count, $courts.Count)
Add-Line ''
Add-Line "=== 1. LONGS ($($long.Count)) ==="; Add-Line ''; foreach ($r in $long) { Add-Full $r }
Add-Line "=== 2. AUTO ($($auto.Count)) ==="; Add-Line ''; foreach ($r in $auto) { Add-Full $r }
Add-Line "=== 3. COURTS ($($courts.Count)) ==="; Add-Line ''
$g = ''; foreach ($r in $courts) { $h = "[$($r.mod)] $($r.file)"; if ($h -ne $g) { Add-Line $h; $g = $h }; Add-Line ("   {0} : {1} => {2}{3}" -f $r.key, $r.n.en, $r.n.fr, $(if ($r.why -and $r.why -ne 'nouveau') { " ($($r.why) ; $($r.before))" })) }

$mods = @($rows | Group-Object mod | Sort-Object Count -Descending)
foreach ($m in ($mods | Select-Object -First 30)) { Write-Host ("{0,6} longs {1,5} auto {2,6} courts  {3}" -f @($m.Group | Where-Object { $_.part -eq 'long' }).Count, @($m.Group | Where-Object { $_.part -eq 'auto' }).Count, @($m.Group | Where-Object { $_.part -eq 'court' }).Count, $m.Name) }
if ($mods.Count -gt 30) { Write-Host "       … et $($mods.Count - 30) autres mods" }
if (-not $rows.Count) { Write-Host "Aucun texte nouveau ou modifié depuis $Since."; return }
$dir = Split-Path -Parent $To; if ($dir -and -not (Test-Path $dir)) { $null = New-Item -ItemType Directory -Force $dir }
[IO.File]::WriteAllText($(if ([IO.Path]::IsPathRooted($To)) { $To } else { Join-Path (Get-Location).Path $To }), $sb.ToString(), (New-Object Text.UTF8Encoding $true))
Write-Host ("Total : {0} longs, {1} auto, {2} courts dans {3} mods." -f $nLong, $auto.Count, $courts.Count, $mods.Count)
if ($Sample -gt 0 -and $long.Count -lt $nLong) { Write-Host "Tirage : $($long.Count) longs sur $nLong." }
Write-Host "Feuille : $To"
