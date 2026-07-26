Add-Type -AssemblyName System.Drawing
$img1 = [System.Drawing.Image]::FromFile('c:\Rager\zheji_app\images\icon\机票样式.png')
Write-Host "机票样式: $($img1.Width)x$($img1.Height) ratio=$([math]::Round($img1.Width/$img1.Height, 4))"
$img1.Dispose()
$img2 = [System.Drawing.Image]::FromFile('c:\Rager\zheji_app\images\icon\票据.png')
Write-Host "票据: $($img2.Width)x$($img2.Height) ratio=$([math]::Round($img2.Width/$img2.Height, 4))"
$img2.Dispose()
