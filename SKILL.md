---
name: Cyberpunk Terminal Ricer
description: Automatically transforms the user's Windows Terminal into a beautiful Cyberpunk setup with Catppuccin Mocha, JetBrains Mono Nerd Font, Oh My Posh, and Fastfetch with a custom Wolf logo.
---

# Cyberpunk Terminal Ricer

This skill automates the complete customization of Windows Terminal to create a stunning Cyberpunk + Wolf aesthetics setup.

When the user asks to apply this setup, follow these exact steps:

1. **Install Prerequisites**:
   - Use `winget install Microsoft.PowerShell --silent` to install PowerShell 7.
   - Instruct the user to manually install JetBrains Mono Nerd Font from NerdFonts.com if they haven't already.

2. **Configure Windows Terminal Settings**:
   - Locate the Windows Terminal settings file at `$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json`.
   - In the `defaults` block, set `colorScheme` to `"Catppuccin Mocha"`. (Generate the Catppuccin Mocha color scheme JSON and insert it into `schemes` if missing).
   - In the `defaults` block, set `font.face` to `"JetBrainsMono Nerd Font Mono"`.
   - Create a profile for `pwsh.exe` and set its GUID as the `defaultProfile`.
   - Copy `resources/background.jpg` from this skill folder to `$env:USERPROFILE\.config\fastfetch\background.jpg`.
   - Set `backgroundImage` to `$env:USERPROFILE\\.config\\fastfetch\\background.jpg` and `backgroundImageOpacity` to `0.5`.

3. **Configure Fastfetch**:
   - Create the `$env:USERPROFILE\.config\fastfetch` directory if it doesn't exist.
   - Copy `resources/wolf.txt` to `$env:USERPROFILE\.config\fastfetch\wolf.txt`.
   - Copy `resources/config.jsonc` to `$env:USERPROFILE\.config\fastfetch\config.jsonc`.

4. **Configure PowerShell Profile**:
   - Edit the PowerShell profile at `~\Documents\PowerShell\Microsoft.PowerShell_profile.ps1`.
   - Initialize Oh My Posh (e.g., `oh-my-posh init pwsh --config 'https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/catppuccin_mocha.omp.json' | Invoke-Expression`).
   - Append `fastfetch` to the end of the profile script so it runs on terminal startup.

Inform the user to completely restart Windows Terminal once the steps are complete.
