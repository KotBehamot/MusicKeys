Add-Type -AssemblyName System.Drawing
$size = 256
$bmp = New-Object System.Drawing.Bitmap($size, $size)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = 'AntiAlias'
$g.InterpolationMode = 'HighQualityBicubic'
$g.CompositingQuality = 'HighQuality'

# Tło: gradient granatowy, z lekkim obwiedzeniem
$rect = New-Object System.Drawing.Rectangle(0, 0, $size, $size)
$c1 = [System.Drawing.Color]::FromArgb(64, 82, 178)
$c2 = [System.Drawing.Color]::FromArgb(31, 42, 107)
$brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect, $c1, $c2, [float]1.0)
$g.FillRectangle($brush, $rect)
$pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(22, 32, 82), 6)
$g.DrawRectangle($pen, 3, 3, $size - 6, $size - 6)

# Biała ósemka (nutka): głowa + lodyga + flaga
$white = [System.Drawing.Brushes]::White
$headRect = New-Object System.Drawing.RectangleF(92, 148, 58, 42)
$g.FillEllipse($white, $headRect)

$stemPen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 10)
$g.DrawLine($stemPen, 150, 70, 150, 164)

$flag = New-Object System.Drawing.Drawing2D.GraphicsPath
$flag.AddBezier(155, 64, 192, 74, 200, 108, 156, 132)
$flag.AddBezier(156, 132, 176, 118, 178, 96, 155, 84)
$flag.CloseFigure()
$g.FillPath($white, $flag)

$out = 'C:\Repos\MusicKeys\icon.png'
$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose()
$bmp.Dispose()
Write-Host "OK: $out"