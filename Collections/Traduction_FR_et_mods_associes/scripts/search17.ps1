# For each expected mod (not a translation) without the 1.7 tag on Steam, search the Workshop (1.7 tag) for a publication
# with the same normalized title: candidate 1.7 republication (Mlie and others republish per version). Read-only.
$W = Split-Path -Parent $MyInvocation.MyCommand.Path
$rows = Import-Csv "$W\steam_attendus.csv" -Delimiter ';' -Encoding UTF8
$api = 'https://api.steampowered.com/ISteamRemoteStorage/GetPublishedFileDetails/v1/'
function Norm($t) { ($t -replace '(?i)\[(1\.\d|legacy|old|abandoned|deprecated|continued)[^\]]*\]', '' -replace '(?i)\((continued|updated|unofficial)[^)]*\)', '' -replace '(?i)\b1\.[0-9]\b', '' -replace '[^\p{L}\p{N}]+', ' ').Trim().ToLowerInvariant() }
function Details($ids) { if (-not $ids.Count) { return @() }; $b = @{ itemcount = $ids.Count }; for ($i = 0; $i -lt $ids.Count; $i++) { $b["publishedfileids[$i]"] = $ids[$i] }; (Invoke-RestMethod $api -Method Post -Body $b).response.publishedfiledetails }
$todo = @($rows | Where-Object { $_.tags -notmatch '1\.7' -and $_.titre -notmatch '(?i)\[fr\]|\bfr\b|fran[cç]ais|traduction|french' })
"à chercher : $($todo.Count)"
$out = foreach ($r in $todo) {
    $q = (Norm $r.titre); if (-not $q) { continue }
    $u = "https://steamcommunity.com/workshop/browse/?appid=294100&searchtext=$([uri]::EscapeDataString($q))&browsesort=textsearch&section=readytouseitems&requiredtags%5B%5D=1.7"
    $html = $null; for ($k = 0; $k -lt 4 -and -not $html; $k++) { try { $html = (Invoke-WebRequest $u -UseBasicParsing -TimeoutSec 30).Content } catch { Start-Sleep 20 } }
    Start-Sleep 3
    $ids = @([regex]::Matches([string]$html, 'sharedfiles/filedetails/\?id=(\d+)') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique | Where-Object { $_ -ne $r.id } | Select-Object -First 10)
    foreach ($d in Details $ids) {
        if ((Norm $d.title) -ne $q) { continue }
        $tags = ($d.tags.tag | Where-Object { $_ -match '^\d\.\d$' }) -join ','
        if ($tags -notmatch '1\.7') { continue }
        [pscustomobject]@{ id = $r.id; titre = $r.titre; tags = $r.tags; nouveauId = $d.publishedfileid; nouveauTitre = $d.title; nouveauxTags = $tags; auteur = $d.creator; maj = [DateTimeOffset]::FromUnixTimeSeconds($d.time_updated).ToString('yyyy-MM-dd') }
    }
}
$out | Export-Csv "$W\versions17.csv" -Delimiter ';' -NoTypeInformation -Encoding UTF8
"candidats : $(@($out).Count)"; $out | ForEach-Object { "  $($_.id) $($_.titre) [$($_.tags)] -> $($_.nouveauId) $($_.nouveauTitre) [$($_.nouveauxTags)]" }
