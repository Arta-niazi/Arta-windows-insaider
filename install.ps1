# install.ps1 - Arta Windows Insider
$ErrorActionPreference = 'Stop'

$owner = 'Arta-niazi'
$repo  = 'Arta-windows-insaider'
$asset = 'arta-windows-insider-setup.zip'
$url   = "https://github.com/$owner/$repo/releases/latest/download/$asset"

$zipPath = Join-Path $env:TEMP $asset
$outDir  = Join-Path $env:TEMP 'arta-windows-insider'

Write-Host 'Downloading Arta Windows Insider...'
Invoke-WebRequest -Uri $url -OutFile $zipPath -UseBasicParsing

if (Test-Path $outDir) { Remove-Item $outDir -Recurse -Force }
Expand-Archive -Path $zipPath -DestinationPath $outDir -Force

$setup = Join-Path $outDir 'arta-windows-insider-setup.exe'
if (-not (Test-Path $setup)) {
    throw 'Setup file was not found in the downloaded archive.'
}

Write-Host 'Starting installer...'
Start-Process -FilePath $setup

Write-Host 'Done. Follow the setup window to finish installation.'
