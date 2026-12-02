$ErrorActionPreference = 'Stop'

$Repo = 'Joni12v/Ki-musik-generator'
$AssetPattern = '^KI-Musik-Setup-.*-x64\.exe$'

Write-Host 'KI-Musik wird heruntergeladen...' -ForegroundColor Cyan

if (-not [Environment]::Is64BitOperatingSystem) {
    throw 'Dieser Installer ist fuer Windows 64-Bit vorgesehen.'
}

try {
    $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases/latest" -Headers @{ 'User-Agent' = 'KI-Musik-Installer' }
} catch {
    throw "Es wurde noch kein oeffentliches GitHub-Release gefunden. Bitte veroeffentliche zuerst das KI-Musik-Release. Details: $($_.Exception.Message)"
}

$asset = $release.assets | Where-Object { $_.name -match $AssetPattern } | Select-Object -First 1

if (-not $asset) {
    throw "Im neuesten Release '$($release.tag_name)' wurde keine passende Windows-x64-Installationsdatei gefunden. Erwartet wird: KI-Musik-Setup-*-x64.exe"
}

$installer = Join-Path $env:TEMP $asset.name

Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $installer -Headers @{ 'User-Agent' = 'KI-Musik-Installer' }

if (-not (Test-Path $installer) -or (Get-Item $installer).Length -lt 1MB) {
    throw 'Der Download ist unvollstaendig oder ungueltig.'
}

Write-Host "Starte $($asset.name)..." -ForegroundColor Green
Start-Process -FilePath $installer -Wait
Remove-Item $installer -Force -ErrorAction SilentlyContinue
Write-Host 'Der Installer wurde beendet.' -ForegroundColor Green
