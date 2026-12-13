Add-Type -AssemblyName System.Drawing
$size = 256
$bmp = New-Object System.Drawing.Bitmap($size, $size)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = 'AntiAlias'
$g.InterpolationMode = 'HighQualityBicubic'
$g.PixelOffsetMode = 'HighQuality'
$g.CompositingQuality = 'HighQuality'

# Tło: gradient granatowy (jaśniej u góry, ciemniej na dole)
$rect = New-Object System.Drawing.Rectangle(0, 0, $size, $size)
$c1 = [System.Drawing.Color]::FromArgb(84, 104, 196)
$c2 = [System.Drawing.Color]::FromArgb(28, 38, 102)
$brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect, $c1, $c2, [float]1.0)
$g.FillRectangle($brush, $rect)
$brush.Dispose()

# Delikatna, półprzezroczysta ramka w stylu "app icon"
$innerPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(120, 255, 255, 255), 2)
$g.DrawRectangle($innerPen, 5, 5, $size - 10, $size - 10)
$innerPen.Dispose()

# Ósemka (nutka): cień + biała forma
$shadow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(110, 10, 18, 55))
$white = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)

# Głowa nuty: owal lekko przechylony
$headRect = New-Object System.Drawing.RectangleF(84, 157, 52, 36)
$g.FillEllipse($shadow, 87, 160, 52, 36)
$g.FillEllipse($white, $headRect)

# Lodyga: od prawej krawędzi głowy w górę
$stemPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(110, 10, 18, 55), 11)
$g.DrawLine($stemPen, 139, 95, 139, 179)
$stemPen.Dispose()
$stemPen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 11)
$g.DrawLine($stemPen, 136, 92, 136, 176)
$stemPen.Dispose()

# Flaga: gładka krzywa od szczytu lodygi
$flag = New-Object System.Drawing.Drawing2D.GraphicsPath
$flag.AddBezier(142, 88, 184, 96, 196, 130, 146, 160)
$flag.AddBezier(146, 160, 166, 146, 168, 122, 141, 106)
$flag.CloseFigure()
# cień przemieszczony o (3,3)
$g.TranslateTransform(3, 3)
$g.FillPath($shadow, $flag)
$g.ResetTransform()
$g.FillPath($white, $flag)

$out = 'C:\Repos\MusicKeys\icon.png'
$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose()
$bmp.Dispose()
Write-Host "OK: $out"