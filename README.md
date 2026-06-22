# Developer Terminal Setup for Windows 🐺💻

A complete, automated "ricing" setup to transform your boring Windows Terminal into a beautiful, highly-productive, cyberpunk-themed developer environment.

![Cyberpunk Wolf Theme Preview](resources/background.jpg)

## 🌟 Features & Tooling

This setup curates the best modern terminal tools into one seamless aesthetic:
- **PowerShell 7**: Upgrades the default Windows PowerShell 5.1 to the modern, blazing-fast cross-platform engine.
- **Oh My Posh**: Provides a fully customized prompt using the gorgeous **Catppuccin Mocha** color scheme, giving you Git status, execution time, and directory context at a glance.
- **Fastfetch**: A system information tool (neofetch alternative) customized to display a custom **Braille Wolf ASCII art** on every terminal startup.
- **JetBrains Mono Nerd Font**: A beautiful developer-focused font with built-in programming ligatures and perfectly rendering terminal icons.
- **Cyberpunk Aesthetics**: Features a custom dark purple city and wolf background perfectly tuned for readability (50% opacity).

---

## 🚀 Installation Guide

There are three ways to apply this setup to your machine. Choose the one that fits you best!

### Method 1: The Automated Installer (Recommended)
We provide a PowerShell script that uses the Windows Package Manager (`winget`) to install all dependencies automatically.

1. Open Windows Terminal as **Administrator**.
2. Clone this repository or download the ZIP file.
3. Navigate to the downloaded folder and run the installer:
   ```powershell
   .\install.ps1
   ```
4. **Important**: The script will prompt you to download and install the `JetBrains Mono Nerd Font` from [NerdFonts.com](https://www.nerdfonts.com/font-downloads). Install the fonts by right-clicking them and selecting "Install".
5. Open Windows Terminal Settings (`Ctrl + ,`) -> **Defaults** -> **Appearance**.
6. Set the Font to `JetBrainsMono Nerd Font Mono`.
7. Set the Background Image to the `resources/background.jpg` file with 50% opacity.
8. Restart your terminal!

### Method 2: For Antigravity AI Users 🤖
If you use the Antigravity AI coding assistant, you can install this entire setup as a "Skill".
1. Copy the `SKILL.md` file and the `resources/` folder from this repo into your local `~/.gemini/config/skills/cyberpunk-terminal-ricer` directory.
2. Open Antigravity and simply say: *"Apply the Cyberpunk Terminal Ricer setup"*
3. Your AI agent will read the skill instructions and automatically configure your JSON settings, move the files, and install everything for you!

### Method 3: Manual Installation
If you prefer doing things by hand:
1. Copy `resources/config.jsonc` and `resources/wolf.txt` to `~/.config/fastfetch/`.
2. Add `oh-my-posh init pwsh --config 'https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/catppuccin_mocha.omp.json' | Invoke-Expression` to your `~/Documents/PowerShell/Microsoft.PowerShell_profile.ps1`.
3. Add `fastfetch` to the end of that same profile.

---

## 🎨 Customization
Want to make it your own? 
- You can easily swap out the `resources/background.jpg` with any wallpaper of your choice.
- Edit `resources/wolf.txt` to replace the Wolf ASCII art with your own custom logo! Just be sure to use Fastfetch color codes like `$1`, `$2`, etc., to keep the Catppuccin color matching.

---
*Built to make the Windows developer experience beautiful.*
