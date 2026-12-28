<#
.SYNOPSIS
    Genere About\Preview.png (630x330) pour chaque mod du pack.

.DESCRIPTION
    - Assemblage de 3 mods representatifs de la famille, separes par des coupures obliques
      (une seule image dans la liste = fond unique, plus utilise depuis le 28/12/2026).
    Le titre blanc contourne de noir et le sous-titre sont poses en bas sur un degrade sombre.
    Un mod peut etre suivi d'un cadrage "@x" (0 = bord gauche, 0.5 = centre, 1 = bord droit) : partie de l'image gardee
    dans la bande. Un avertissement signale un mod sorti de la famille (Families.json).
    Lit seulement les images About\Preview.* du workshop (lecture seule) ; ecrit seulement dans le pack.
    -OutDir <dossier> : essai, ecrit <Famille>.png dans ce dossier au lieu de remplacer les Preview.png du pack.
#>
param([string]$WorkshopPath = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100',
      [string]$OutDir,
      [string[]]$Only)   # -Only HighTech,Other : seulement ces familles (prefixe FrenchPack_ facultatif)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$W = 630; $H = 330
$ids = Get-Content (Join-Path $PSScriptRoot 'WorkshopIds.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$cc = [string][char]0xE7   # c cedille
$titleText = 'Pack de traduction'

# Mods servant de base a la preview de chaque famille (tous presents dans le pack).
$sources = [ordered]@{
    'FrenchPack_VanillaExpanded' = @('vanillaexpanded.vfecore@0.8', 'oskarpotocki.vanillafactionsexpanded.core@0.5', 'vanillaexpanded.vplantse@0.53')
    'FrenchPack_Alpha'           = @('sarg.alphaanimals@0.2', 'sarg.alphamechs@0.75', 'sarg.alphagenes@0.8')
    'FrenchPack_Aoba'            = @('aoba.deadmanswitch.core@0.8', 'breadmo.cinders@0.72', 'aoba.fortress.industrial@0.55')
    'FrenchPack_HighTech'        = @('sunsetmoderteam.sunsettechnology3@0.38', 'tot.celetech.mkiii@0.2', 'ushanka.hackingexpansion@0.5')
    'FrenchPack_Progression'     = @('ferny.progressioneducation@0.15', 'ferny.worldbuilder@0.55', 'ferny.perspectiveshift@0.5')
    'FrenchPack_Psycasts'        = @('vpe.pyromancer.sentinel@0.5', 'vanillaexpanded.vpsycastse@0.36', 'vpe.hydromancer.sentinel@0.5')
    'FrenchPack_Odyssey'         = @('vanillaexpanded.gravship@0.35', 'vanillaexpanded.vexploratione@0.4', 'als.gravtech@0.5')
    'FrenchPack_Anomaly'         = @('nuanki.controlledrituals@0.5', 'hailuan.voiduniverse@0.5', 'mo.mhscanner@0.5')
    'FrenchPack_Biotech'         = @('resplice.xotr.charmweavers@0.5', 'mortis.apexmechanoids@0.3', 'ninagoblin.enhancedvatlearning@0.5')
    'FrenchPack_Vehicules'       = @('sarg.alphavehiclesearlycars@0.84', 'oskarpotocki.vanillavehiclesexpanded@0.48', 'smashphil.vehicleframework@0.58')
    'FrenchPack_Medecine'        = @('lts.i@0.72', 'vat.epoeforked@0.5', 'onofre150.me.vaccines@0.5')
    'FrenchPack_Equipement'      = @('catlover366.bootsandgloves@0.15', 'arquebus.morepersonatraits@0.35', 'ocarina.prisonerjumpsuits@0.5')
    'FrenchPack_Construction'    = @('sbz.neatstorage@0.25', 'rebuild.cotr.doorsandcorners@0.52', 'ks.flooringfloors@0.7')
    'FrenchPack_Production'      = @('cn.moreusefulmaterials@0.45', 'arylice.rimworld.automaticstumpchopping@0.55', 'chrisb.recipesoftherim@0.8')
    'FrenchPack_Factions'        = @('shunter.bettertradersguild@0.2', 'orion.hospitality@0.5', 'albion.goexplore@0.62')
    'FrenchPack_Colons'          = @('telardo.romanceontherim@0.5', 'dubwise.dubsbadhygiene@0.5', 'nals.facialanimation@0.42')
    'FrenchPack_Ideologie'       = @('anthitei.athsstylenorse.style@0.28', 'godsfathermixtape.worksitesexpanded@0.38', 'mx.waymakers@0.5')
    'FrenchPack_Biomes'          = @('memegoddess.giddyup@0.5', 'regrowth.botr.core@0.5', 'biomesteam.biomesfossils@0.5')
    'FrenchPack_Interface'       = @('jaxe.bubbles@0.35', 'jaxe.rimhud@0.5', 'lazyfridaystudio.uirethemed.core@0.5')
    'FrenchPack_Medieval'        = @('onyxae.dragonsdescent', 'dankpyon.medieval.overhaul', 'neronix17.outland.core')
    'FrenchPack_Other'           = @('imranfish.xmlextensions@0.8', 'ogre.ogrestack@0.5', 'neronix17.tweaksgalore@0.5')
}
$subtitles = [ordered]@{
    'FrenchPack_VanillaExpanded' = "S$([char]0xE9)rie Vanilla Expanded"
    'FrenchPack_Alpha'           = "S$([char]0xE9)rie Alpha"
    'FrenchPack_Aoba'            = "Dead Man's Switch, Cinders, Exosuit, Fortifications"
    'FrenchPack_HighTech'        = 'Haute Technologie'
    'FrenchPack_Progression'     = 'Progression'
    'FrenchPack_Psycasts'        = 'Psycasts'
    'FrenchPack_Odyssey'         = 'Autour du DLC Odyssey'
    'FrenchPack_Anomaly'         = 'Autour du DLC Anomaly'
    'FrenchPack_Biotech'         = "G$([char]0xE8)nes, m$([char]0xE9)cano$([char]0xEF)des et enfants"
    'FrenchPack_Vehicules'       = "V$([char]0xE9)hicules"
    'FrenchPack_Medecine'        = "M$([char]0xE9)decine et implants"
    'FrenchPack_Equipement'      = "Armes et $([char]0xE9)quipement"
    'FrenchPack_Construction'    = 'Construction et mobilier'
    'FrenchPack_Production'      = 'Production et travail'
    'FrenchPack_Factions'        = "Factions, qu$([char]0xEA)tes et commerce"
    'FrenchPack_Colons'          = 'Colons'
    'FrenchPack_Ideologie'       = "Id$([char]0xE9)ologie"
    'FrenchPack_Biomes'          = 'Biomes, plantes et animaux'
    'FrenchPack_Interface'       = 'Interface'
    'FrenchPack_Medieval'        = "M$([char]0xE9)di$([char]0xE9)val et fantastique"
    'FrenchPack_Other'           = 'Mods divers'
}
function Get-PreviewImage([string]$packageId) {
    # Un identifiant numerique est pris tel quel (mod hors pack, ex. VEF) ; sinon on cherche le packageId.
    if ($packageId -match '^\d+$') { $wid = $packageId }
    else {
        $p = $ids.PSObject.Properties[$packageId.ToLowerInvariant()]
        if (-not $p) { throw "Pas d'identifiant Workshop pour $packageId" }
        $wid = $p.Value
    }
    foreach ($ext in 'png', 'jpg', 'jpeg', 'gif') {
        $f = Join-Path $WorkshopPath "$wid\About\Preview.$ext"
        if (-not (Test-Path $f)) { $f = Join-Path 'D:\Jeux\Rimworld\Miroir\mods\steamapps\workshop\content\294100' "$wid\About\Preview.$ext" }   # miroir SteamCMD
        if (Test-Path $f) {
            $bytes = [System.IO.File]::ReadAllBytes($f)
            $ms = New-Object System.IO.MemoryStream (, $bytes)
            return [System.Drawing.Image]::FromStream($ms)
        }
    }
    throw "Pas de Preview pour $packageId ($($p.Value))"
}

# Dessine l'image en mode "cover" (recadree selon focus, au centre par defaut) dans le rectangle englobant donne.
function Draw-Cover($g, $img, [int]$x, [int]$y, [int]$w, [int]$h, [double]$focus = 0.5) {
    $scale = [Math]::Max($w / $img.Width, $h / $img.Height)
    $sw = $w / $scale; $sh = $h / $scale
    $sx = [Math]::Min([Math]::Max($img.Width * $focus - $sw / 2, 0), $img.Width - $sw); $sy = ($img.Height - $sh) / 2
    $dest = [System.Drawing.Rectangle]::new($x, $y, $w, $h)
    $g.DrawImage($img, $dest, [single]$sx, [single]$sy, [single]$sw, [single]$sh, [System.Drawing.GraphicsUnit]::Pixel)
}

$onlyList = @($Only | ForEach-Object { $_ -split '[,;]' } | ForEach-Object { $_.Trim() } | Where-Object { $_ } |
    ForEach-Object { if ($_ -like 'FrenchPack_*') { $_ } else { "FrenchPack_$_" } })
$familyMods = @{}
foreach ($f in (Get-Content (Join-Path $PSScriptRoot 'Families.json') -Raw -Encoding UTF8 | ConvertFrom-Json)) { $familyMods[$f.folder] = @($f.mods | ForEach-Object { $_.packageId.ToLowerInvariant() }) }
$inv = [Globalization.CultureInfo]::InvariantCulture
foreach ($fam in ($sources.Keys)) {
    if ($onlyList.Count -gt 0 -and $onlyList -notcontains $fam) { continue }
    $imgs = @(); $foci = @()
    foreach ($src in $sources[$fam]) {
        $srcId, $srcX = $src -split '@'
        if ($srcId -notmatch '^\d+$' -and $familyMods[$fam] -notcontains $srcId.ToLowerInvariant()) { Write-Warning "$fam : $srcId n'est plus dans la famille" }
        $imgs += Get-PreviewImage $srcId
        $foci += $(if ($srcX) { [double]::Parse($srcX, $inv) } else { 0.5 })
    }
    $bmp = New-Object System.Drawing.Bitmap $W, $H
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'; $g.InterpolationMode = 'HighQualityBicubic'
    $g.TextRenderingHint = 'AntiAlias'; $g.PixelOffsetMode = 'HighQuality'
    $g.Clear([System.Drawing.Color]::FromArgb(8, 10, 24))

    $n = $imgs.Count
    if ($n -eq 1) {
        Draw-Cover $g $imgs[0] 0 0 $W $H $foci[0]
    } else {
        # n bandes separees par des coupures obliques (decalage de 'slant' pixels entre le haut et le bas)
        $slant = 60
        $step = $W / $n
        for ($i = 0; $i -lt $n; $i++) {
            $xl = $i * $step; $xr = ($i + 1) * $step
            $pts = New-Object 'System.Collections.Generic.List[System.Drawing.PointF]'
            $leftTop = if ($i -eq 0) { 0 } else { $xl + $slant / 2 }
            $leftBot = if ($i -eq 0) { 0 } else { $xl - $slant / 2 }
            $rightTop = if ($i -eq $n - 1) { $W } else { $xr + $slant / 2 }
            $rightBot = if ($i -eq $n - 1) { $W } else { $xr - $slant / 2 }
            $pts.Add([System.Drawing.PointF]::new($leftTop, 0)); $pts.Add([System.Drawing.PointF]::new($rightTop, 0))
            $pts.Add([System.Drawing.PointF]::new($rightBot, $H)); $pts.Add([System.Drawing.PointF]::new($leftBot, $H))
            $path = New-Object System.Drawing.Drawing2D.GraphicsPath
            $path.AddPolygon($pts.ToArray())
            $state = $g.Save()
            $g.SetClip($path)
            # bande englobante de la partie (marge pour couvrir les biais)
            $bx = [int][Math]::Max(0, [Math]::Min($leftTop, $leftBot)); $bw = [int]([Math]::Min($W, [Math]::Max($rightTop, $rightBot)) - $bx)
            Draw-Cover $g $imgs[$i] $bx 0 $bw $H $foci[$i]
            $g.Restore($state)
            if ($i -lt $n - 1) {
                $pen = New-Object System.Drawing.Pen ([System.Drawing.Color]::White), 3
                $g.DrawLine($pen, [single]($xr + $slant / 2), 0, [single]($xr - $slant / 2), [single]$H)
            }
        }
    }

    # degrade sombre en bas pour la lisibilite du titre
    $grad = New-Object System.Drawing.Drawing2D.LinearGradientBrush ([System.Drawing.Point]::new(0, 160)), ([System.Drawing.Point]::new(0, $H)), ([System.Drawing.Color]::FromArgb(0, 0, 0, 0)), ([System.Drawing.Color]::FromArgb(215, 0, 0, 0))
    $g.FillRectangle($grad, 0, 160, $W, $H - 160)

    # petit drapeau tricolore discret en haut a gauche
    $cols = @([System.Drawing.Color]::FromArgb(255, 40, 80, 190), [System.Drawing.Color]::FromArgb(255, 240, 240, 240), [System.Drawing.Color]::FromArgb(255, 210, 40, 50))
    for ($i = 0; $i -lt 3; $i++) { $g.FillRectangle((New-Object System.Drawing.SolidBrush $cols[$i]), ($W - 168) + 56 * $i, 0, 56, 80) }

    $fT = New-Object System.Drawing.Font 'Segoe UI', 36, ([System.Drawing.FontStyle]::Bold), ([System.Drawing.GraphicsUnit]::Pixel)
    $fS = New-Object System.Drawing.Font 'Segoe UI', 22, ([System.Drawing.FontStyle]::Regular), ([System.Drawing.GraphicsUnit]::Pixel)
    $sf = New-Object System.Drawing.StringFormat; $sf.Alignment = 'Center'
    function DrawOutlined($text, $font, $y, $size) {
        $path = New-Object System.Drawing.Drawing2D.GraphicsPath
        $path.AddString($text, $font.FontFamily, [int]$font.Style, $size, ([System.Drawing.PointF]::new($W / 2, $y)), $sf)
        $g.DrawPath((New-Object System.Drawing.Pen ([System.Drawing.Color]::Black), 5), $path)
        $g.FillPath([System.Drawing.Brushes]::White, $path)
    }
    DrawOutlined $titleText $fT 232 36
    DrawOutlined $subtitles[$fam] $fS 282 22

    $dir = if ($OutDir) { $OutDir } else { Join-Path $PSScriptRoot "$fam\About" }
    New-Item -ItemType Directory -Force $dir | Out-Null
    $bmp.Save((Join-Path $dir $(if ($OutDir) { "$($fam -replace '^FrenchPack_', '').png" } else { 'Preview.png' })), [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $bmp.Dispose(); $imgs | ForEach-Object { $_.Dispose() }
    Write-Host "$fam : $($sources[$fam] -join ' + ')"
}
Write-Host 'Previews generees.'
