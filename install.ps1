Write-Host "Starting Developer Terminal Setup..." -ForegroundColor Cyan

# Install dependencies via winget
Write-Host "Installing PowerShell 7, Oh My Posh, and Fastfetch..."
winget install --id Microsoft.PowerShell --silent
winget install --id JanDeDobbeleer.OhMyPosh --silent
winget install --id fastfetch-cli.fastfetch --silent

# Setup Fastfetch config & download remote assets
Write-Host "Configuring Fastfetch & Downloading Assets..."
$ffDir = "$env:USERPROFILE\.config\fastfetch"
if (-not (Test-Path $ffDir)) { New-Item -ItemType Directory -Force -Path $ffDir | Out-Null }

$baseUrl = "https://raw.githubusercontent.com/1himanshu1804442/Developer-Terminal-Setup/master/resources"
try {
    Invoke-WebRequest -Uri "$baseUrl/config.jsonc" -OutFile "$ffDir\config.jsonc" -UseBasicParsing
    Invoke-WebRequest -Uri "$baseUrl/wolf.txt" -OutFile "$ffDir\wolf.txt" -UseBasicParsing
    Invoke-WebRequest -Uri "$baseUrl/background.jpg" -OutFile "$ffDir\background.jpg" -UseBasicParsing
} catch {
    Write-Host "Failed to download remote assets. If you cloned this repository locally, copy the resources folder into $ffDir manually." -ForegroundColor Yellow
}

# Setup PowerShell profile
Write-Host "Configuring PowerShell Profile..."
$profileDir = "$env:USERPROFILE\Documents\PowerShell"
if (-not (Test-Path $profileDir)) { New-Item -ItemType Directory -Force -Path $profileDir | Out-Null }
$profilePath = "$profileDir\Microsoft.PowerShell_profile.ps1"

$profileContent = @"
oh-my-posh init pwsh --config 'https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/catppuccin_mocha.omp.json' | Invoke-Expression
fastfetch
"@
Set-Content -Path $profilePath -Value $profileContent -Force

Write-Host "--------------------------------------------------------" -ForegroundColor Magenta
Write-Host "Setup almost complete! To finish:" -ForegroundColor Green
Write-Host "1. Download 'JetBrains Mono Nerd Font' from NerdFonts.com and install it." -ForegroundColor Yellow
Write-Host "2. Open Windows Terminal Settings -> Defaults -> Appearance." -ForegroundColor Yellow
Write-Host "3. Set Font to 'JetBrainsMono Nerd Font Mono'." -ForegroundColor Yellow
Write-Host "4. Set Background Image to '$ffDir\background.jpg' with 50% opacity." -ForegroundColor Yellow
Write-Host "--------------------------------------------------------" -ForegroundColor Magenta
Write-Host "Restart your terminal to see the changes!" -ForegroundColor Cyan
