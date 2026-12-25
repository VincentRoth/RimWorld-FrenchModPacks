# Sources des mods pour les scripts du pack (à charger par « . (Join-Path <Inventaire> 'Sources.ps1') »).
# Workshop de Steam (mods abonnés, lecture seule), dossier Mods du jeu (lecture seule) et miroir SteamCMD
# (D:\Jeux\Rimworld\Miroir, Update-Miroir.ps1) : source de repli, un mod abonné l'emporte toujours.
# Dans work\inventory.csv, source = workshop | local | miroir ; pour « miroir », dossier = chemin complet.
$WorkshopContent = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$MirrorContent = 'D:\Jeux\Rimworld\Miroir\mods\steamapps\workshop\content\294100'
$GameModsDir = 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld\Mods'

# Dossiers de contenu Workshop existants, workshop d'abord.
function Get-ContentRoots { @($WorkshopContent, $MirrorContent) | Where-Object { Test-Path $_ } }

# Dossier d'un mod à partir d'une ligne d'inventaire (source, dossier).
function Get-ModDir($row) {
    # mod du miroir abonné depuis l'inventaire : la copie du workshop l'emporte (25/12/2026)
    if ($row.source -eq 'miroir') { $w = Join-Path $WorkshopContent (Split-Path -Leaf ([string]$row.dossier)); if (Test-Path -LiteralPath $w) { return $w } }
    if ([IO.Path]::IsPathRooted([string]$row.dossier)) { return [string]$row.dossier }
    if ($row.source -eq 'local') { return (Join-Path $GameModsDir $row.dossier) }
    return (Join-Path $WorkshopContent $row.dossier)
}

# ID Workshop d'une ligne d'inventaire ('' pour un mod local).
function Get-RowWorkshopId($row) {
    if ($row.source -eq 'workshop') { return [string]$row.dossier }
    if ($row.source -eq 'miroir') { return (Split-Path -Leaf ([string]$row.dossier)) }
    return ''
}

# Dossier d'un article Workshop par son ID : workshop, sinon miroir ; $null s'il manque.
function Get-WorkshopItemDir([string]$id) {
    foreach ($r in Get-ContentRoots) { $d = Join-Path $r $id; if (Test-Path -LiteralPath $d) { return $d } }
    return $null
}

# Dates de mise à jour Steam (timeupdated) des articles installés : manifestes du workshop et du miroir.
function Get-SteamUpdates {
    $upd = @{}
    foreach ($root in Get-ContentRoots) {
        $acf = Join-Path (Split-Path (Split-Path $root -Parent) -Parent) 'appworkshop_294100.acf'
        if (-not (Test-Path $acf)) { continue }
        $cur = $null; $inItems = $false
        foreach ($l in Get-Content $acf) {
            if ($l -match '"WorkshopItemsInstalled"') { $inItems = $true } elseif ($l -match '"WorkshopItemDetails"') { $inItems = $false }
            if (-not $inItems) { continue }
            if ($l -match '^\s*"(\d+)"\s*$') { $cur = $Matches[1] }
            elseif ($cur -and $l -match '"timeupdated"\s+"(\d+)"' -and -not $upd.ContainsKey($cur)) { $upd[$cur] = [DateTimeOffset]::FromUnixTimeSeconds([long]$Matches[1]).LocalDateTime }
        }
    }
    $upd
}
