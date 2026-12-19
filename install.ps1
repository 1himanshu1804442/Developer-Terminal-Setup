Write-Host "Starting Developer Terminal Setup..." -ForegroundColor Cyan

# Install dependencies via winget when available
Write-Host "Installing PowerShell 7, Oh My Posh, and Fastfetch..."
if (Get-Command winget -ErrorAction SilentlyContinue) {
    $packages = @(
        "Microsoft.PowerShell",
        "JanDeDobbeleer.OhMyPosh",
        "fastfetch-cli.fastfetch"
    )
    foreach ($pkg in $packages) {
        winget install --id $pkg --silent --accept-package-agreements --accept-source-agreements
        if ($LASTEXITCODE -ne 0) {
            Write-Warning "winget exited with code $LASTEXITCODE while installing $pkg (it may already be installed or require Administrator rights)."
        }
    }
} else {
    Write-Warning "winget was not found. Please install PowerShell 7, Oh My Posh, and Fastfetch manually."
}

# Setup Fastfetch config: prefer local repository assets when cloned, otherwise download from GitHub (for irm | iex installs).
Write-Host "Configuring Fastfetch Assets..."
$ffDir = Join-Path -Path $env:USERPROFILE -ChildPath ".config\fastfetch"
if (-not (Test-Path -Path $ffDir)) {
    New-Item -ItemType Directory -Force -Path $ffDir | Out-Null
}

$localResources = if ($PSScriptRoot) { Join-Path -Path $PSScriptRoot -ChildPath "resources" } else { $null }
if ($localResources -and (Test-Path -Path $localResources)) {
    Copy-Item -Path (Join-Path -Path $localResources -ChildPath "config.jsonc") -Destination (Join-Path -Path $ffDir -ChildPath "config.jsonc") -Force
    Copy-Item -Path (Join-Path -Path $localResources -ChildPath "wolf.txt") -Destination (Join-Path -Path $ffDir -ChildPath "wolf.txt") -Force
    Copy-Item -Path (Join-Path -Path $localResources -ChildPath "background.jpg") -Destination (Join-Path -Path $ffDir -ChildPath "background.jpg") -Force
} else {
    $baseUrl = "https://raw.githubusercontent.com/1himanshu1804442/Developer-Terminal-Setup/master/resources"
    try {
        Invoke-WebRequest -Uri "$baseUrl/config.jsonc" -OutFile (Join-Path -Path $ffDir -ChildPath "config.jsonc") -UseBasicParsing
        Invoke-WebRequest -Uri "$baseUrl/wolf.txt" -OutFile (Join-Path -Path $ffDir -ChildPath "wolf.txt") -UseBasicParsing
        Invoke-WebRequest -Uri "$baseUrl/background.jpg" -OutFile (Join-Path -Path $ffDir -ChildPath "background.jpg") -UseBasicParsing
    } catch {
        Write-Warning "Failed to download remote assets: $($_.Exception.Message). If you cloned this repository locally, copy the resources folder into $ffDir manually."
    }
}

# Setup PowerShell profile without overwriting any existing user configuration.
# Why append idempotently? Users may already have aliases, env vars, or modules in Microsoft.PowerShell_profile.ps1.
Write-Host "Configuring PowerShell Profile..."
$profileDir = Join-Path -Path $env:USERPROFILE -ChildPath "Documents\PowerShell"
if (-not (Test-Path -Path $profileDir)) {
    New-Item -ItemType Directory -Force -Path $profileDir | Out-Null
}
$profilePath = Join-Path -Path $profileDir -ChildPath "Microsoft.PowerShell_profile.ps1"

$ompLine = "oh-my-posh init pwsh --config 'https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/catppuccin_mocha.omp.json' | Invoke-Expression"
$ffLine = "fastfetch"

if (-not (Test-Path -Path $profilePath)) {
    Set-Content -Path $profilePath -Value "$ompLine`r`n$ffLine" -Encoding UTF8
} else {
    $existingProfile = Get-Content -Path $profilePath -Raw -Encoding UTF8
    $linesToAdd = @()
    if ($existingProfile -notmatch "oh-my-posh\s+init") {
        $linesToAdd += $ompLine
    }
    if ($existingProfile -notmatch "(?m)^\s*fastfetch\b") {
        $linesToAdd += $ffLine
    }
    if ($linesToAdd.Count -gt 0) {
        $backupPath = "$profilePath.bak"
        Copy-Item -Path $profilePath -Destination $backupPath -Force
        Write-Host "Backed up existing profile to $backupPath" -ForegroundColor DarkGray
        Add-Content -Path $profilePath -Value ("`r`n" + ($linesToAdd -join "`r`n")) -Encoding UTF8
    } else {
        Write-Host "PowerShell profile already configures Oh My Posh and Fastfetch." -ForegroundColor DarkGray
    }
}

Write-Host "--------------------------------------------------------" -ForegroundColor Magenta
Write-Host "Setup almost complete! To finish:" -ForegroundColor Green
Write-Host "1. Download 'JetBrains Mono Nerd Font' from NerdFonts.com and install it." -ForegroundColor Yellow
Write-Host "2. Open Windows Terminal Settings -> Defaults -> Appearance." -ForegroundColor Yellow
Write-Host "3. Set Font to 'JetBrainsMono Nerd Font Mono'." -ForegroundColor Yellow
Write-Host "4. Set Background Image to '$ffDir\background.jpg' with 50% opacity." -ForegroundColor Yellow
Write-Host "--------------------------------------------------------" -ForegroundColor Magenta
Write-Host "Restart your terminal to see the changes!" -ForegroundColor Cyan
