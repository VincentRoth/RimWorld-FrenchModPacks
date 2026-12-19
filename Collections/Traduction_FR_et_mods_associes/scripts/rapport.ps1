param([string]$D)
$S = Split-Path -Parent $MyInvocation.MyCommand.Path
$act = @(Import-Csv (Join-Path $S 'actions.csv') -Delimiter ';' -Encoding UTF8)
$cov = @(Import-Csv (Join-Path $S 'couverture.csv') -Delimiter ';' -Encoding UTF8)
$dec = @(Import-Csv (Join-Path $S 'decisions_mods.csv') -Delimiter ';' -Encoding UTF8)
$sb = New-Object System.Text.StringBuilder
function L($t) { [void]$sb.AppendLine($t) }
L '# Collection « Traduction FR et mods associés » : proposition du 12/12/2026'
L ''
L 'Collection Steam 3531953353 : 902 articles (461 mods, 441 traductions) et 9 collections liées. Jeu en 1.7.'
L 'Sources : workshop local (About.xml, dates du manifeste Steam), Use This Instead (replacements.json du 12/11/2026, workshop 3396308787), No Version Warning 1.7 (workshop 2599504692), couverture mesurée par `Inventaire\Test-FrEmbarque.ps1 -Ref … -Rapide` (mod seul, sans textes implicites).'
L 'Seuil de couverture : 80 % (meilleure traduction du mod). Mods 1.6 gardés (126, voir « À décider »).'
L ''
$sections = @(
  @{ t = '1. Retirer : mods plus à jour (≤ 1.5 ou abandonnés, sans remplaçant utilisable)'; f = { $_.etape -eq '1' } },
  @{ t = '2. Remplacer : version plus récente prise en compte par la traduction'; f = { $_.etape -eq '2' } },
  @{ t = '3. Retirer : traduction incomplète (moins de 80 %) ou absente'; f = { $_.etape -eq '3' } },
  @{ t = 'Traductions retirées par suite'; f = { $_.etape -eq 'suite' } },
  @{ t = '4. Ajouter : traductions récentes installées hors collection et leurs mods'; f = { $_.etape -eq '4' } },
  @{ t = '5. Retirer : traduction sans apport, français intégré du mod jugé bon (collection des mods au français intégré)'; f = { $_.etape -eq '5' } },
  @{ t = '6. Ajouter : traductions françaises trouvées sur le Workshop (base RimSort et recherche, Inventaire\Find-TraductionsFr.ps1) et leurs mods'; f = { $_.etape -eq '6' } },
  @{ t = '7. Ajouter : traductions trouvées sur le Workshop dont le mod visé a été téléchargé au miroir, et leurs mods'; f = { $_.etape -eq '7' } },
  @{ t = 'VE. Retirer : mods de l''équipe Vanilla Expanded (Oskar Potocki et son équipe ; collection Vanilla Expanded du pack) et leurs traductions ; extensions d''autres auteurs gardées'; f = { $_.etape -eq 'VE' } },
  @{ t = '8. Une seule traduction par mod : traductions qui ne sont la référence d''aucun mod'; f = { $_.etape -eq '8' } })
foreach ($s in $sections) {
  $rows = @($act | Where-Object $s.f)
  L "## $($s.t) ($($rows.Count))"; L ''
  L '| Action | ID | Titre | Raison |'; L '|---|---|---|---|'
  foreach ($r in $rows) { L ("| {0} | {1} | {2} | {3} |" -f $r.action, $r.id, ($r.titre -replace '\|', '/'), ($r.raison -replace '\|', '/')) }
  L ''
}
L '## Traductions gardées avec défauts signalés (mots anglais, textes identiques ou vides ≥ 15 %)'; L ''
foreach ($c in $cov | Where-Object { $_.niveau -like 'complète + défauts' }) { L "- $($c.mod) ← $($c.tr) : $($c.couverture), $($c.defauts)" }
L ''
L '## Non mesurés'; L ''
foreach ($c in $cov | Where-Object niveau -eq 'non mesuré' | Sort-Object mod -Unique) { L "- $($c.mod) ← $($c.tr) (extraction en échec ou traduction sans dossier French reconnu)" }
L ''
L '## À décider : mods 1.6 sans version 1.7'; L ''
$g = $dec | Where-Object etat -eq '1.6'
L "$(@($g).Count) mods, dont $(@($g | Where-Object dll -eq 'oui').Count) avec DLL (plus fragiles en 1.7). Liste : decisions_mods.csv (colonne etat = 1.6)."
[IO.File]::WriteAllText((Join-Path $D 'Proposition.md'), $sb.ToString(), (New-Object System.Text.UTF8Encoding($true)))
