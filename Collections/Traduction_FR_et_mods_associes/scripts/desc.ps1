param([string]$D)
$S = Split-Path -Parent $MyInvocation.MyCommand.Path
$act = @(Import-Csv (Join-Path $S 'actions.csv') -Delimiter ';' -Encoding UTF8)
function Short($t) { ($t -replace '\s*\[(Fr|FR)\]\s*$', '' -replace '\s+', ' ').Trim() }
$sb = New-Object System.Text.StringBuilder
function L($t) { [void]$sb.AppendLine($t) }
L "Pour retrouver les traductions et les mods associés : c'est bien de trouver des mods sympas, c'est mieux de pouvoir vérifier s'il existe une traduction :)"
L ''
L '[h2]Mise à jour du 12/12/2026 (RimWorld 1.7)[/h2]'
L 'Critères : mod encore maintenu (1.6 ou plus, ou signalé fonctionnel par No Version Warning) ; version plus récente (Use This Instead) reprise quand la traduction la prend en compte ; traduction gardée si elle couvre au moins 80 % des textes du mod (mesure automatique).'
L "Une seule traduction par mod : quand plusieurs traductions couvrent un mod, la plus complète est gardée."
$ids = @{}; $idf = 'D:\Jeux\Rimworld\Dibolic_FrenchModsPack\Collections\Ids_collections.csv'; if (Test-Path $idf) { Import-Csv $idf -Delimiter ';' -Encoding UTF8 | ForEach-Object { $ids[$_.collection] = $_.workshopId } }
$veLink = if ($ids['VanillaExpanded']) { "https://steamcommunity.com/sharedfiles/filedetails/?id=$($ids['VanillaExpanded'])" } else { 'LIEN_COLLECTION_VanillaExpanded' }
L "Les mods Vanilla Expanded de l'équipe d'Oskar Potocki n'y sont pas (limite de 1 000 articles d'une collection) : ils sont traduits par le pack français et réunis dans ses collections : [url=$veLink]Vanilla Expanded[/url] (Psycasts, Gravship et Vehicles dans les collections Psycasts, Odyssey et Véhicules du pack). Les extensions d'autres auteurs restent ici."
$rep = @($act | Where-Object { $_.etape -eq '2' -and $_.action -eq 'ajouter' } | Sort-Object id -Unique)
L ''; L ("[b]Remplacés par une version à jour ($($rep.Count))[/b] : " + (($rep | ForEach-Object { Short $_.titre } | Select-Object -Unique) -join ', '))
$r1 = @($act | Where-Object { $_.etape -eq '1' -or ($_.etape -eq '2' -and $_.action -eq 'retirer' -and $false) })
L ''; L ("[b]Retirés, mod plus mis à jour ($($r1.Count))[/b] : " + (($r1 | ForEach-Object { Short $_.titre } | Select-Object -Unique) -join ', '))
$r3 = @($act | Where-Object { $_.etape -eq '3' -and $_.action -eq 'retirer' })
L ''; L ("[b]Retirés, traduction incomplète ($($r3.Count))[/b] : " + (($r3 | ForEach-Object { Short $_.titre } | Select-Object -Unique) -join ', '))
$nTr = @($act | Where-Object { $_.etape -eq 'suite' }).Count
L ''; L "Les traductions de ces mods ($nTr) sont retirées avec eux."
$r5 = @($act | Where-Object { $_.etape -eq '5' -and $_.titre -notmatch '\[(Fr|FR)\]\s*$' })
if ($r5.Count) { L ''; L ("[b]Retirés avec leur traduction, qui n'ajoute rien au bon français du mod ($($r5.Count))[/b] : " + (($r5 | ForEach-Object { Short $_.titre } | Select-Object -Unique) -join ', ') + '. Ils sont dans la collection des mods au français intégré.') }
$a4 = @($act | Where-Object { $_.etape -eq '4' })
L ''; L ("[b]Ajoutés ($($a4.Count))[/b] : " + (($a4 | ForEach-Object { Short $_.titre } | Select-Object -Unique) -join ', '))
$a6 = @($act | Where-Object { $_.etape -in '6', '7' -and $_.action -eq 'ajouter' })
if ($a6.Count) {
    # translations only (their mods follow); Vanilla Expanded ones counted, the others named (Steam limit: 8,000 characters)
    $t6 = @($a6 | Where-Object { $_.raison -notlike 'traduit à*' }); $m6 = $a6.Count - $t6.Count
    $veRx = '^(Vanilla|VPE|VFE|VRE|VGE|VQE)'
    $ve = @($t6 | Where-Object { $_.titre -match $veRx })
    $oth = @($t6 | Where-Object { $_.titre -notmatch $veRx } | ForEach-Object { Short ($_.titre -replace '\s*([-–—]\s*)?(Traduction fran[cç]aise|Traduction FR|French|FR)\s*$', '') } | Select-Object -Unique)
    L ''; L ("[b]Ajoutés, traductions françaises trouvées sur le Workshop ($($t6.Count), avec $m6 mods)[/b] : $($ve.Count) traductions de Vanilla Expanded, et " + ($oth -join ', ') + '.')
}
$r8 = @($act | Where-Object { $_.etape -eq '8' -and $_.action -eq 'retirer' })
if ($r8.Count) { L ''; L ("[b]Une seule traduction par mod : retirées, une autre traduction du même mod est plus complète ($($r8.Count))[/b] : " + (($r8 | ForEach-Object { Short $_.titre } | Select-Object -Unique) -join ', ') + '.') }
$txt = $sb.ToString()
[IO.File]::WriteAllText((Join-Path $D 'description_TraductionFR.txt'), $txt, (New-Object System.Text.UTF8Encoding($true)))
"caractères : $($txt.Length) ; octets : $([Text.Encoding]::UTF8.GetByteCount($txt))"
