# Developer Terminal Setup for Windows 🐺💻

[![CI](https://github.com/1himanshu1804442/Developer-Terminal-Setup/actions/workflows/ci.yml/badge.svg)](https://github.com/1himanshu1804442/Developer-Terminal-Setup/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

One-command setup for a modern Windows developer workstation featuring PowerShell 7, Fastfetch, Oh My Posh, Nerd Fonts, and a cyberpunk-themed terminal experience.

![Cyberpunk Wolf Theme Preview](resources/preview.png)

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

### Method 1: The One-Line Automated Installer (Recommended)
You can install the entire setup directly over the internet by running this single command in your current Windows Terminal (run as Administrator for best results):
```powershell
irm https://raw.githubusercontent.com/1himanshu1804442/Developer-Terminal-Setup/master/install.ps1 | iex
```
**Important**: The script will prompt you to download and install the `JetBrains Mono Nerd Font` manually. You will also need to update your Windows Terminal Settings (`Ctrl + ,`) -> **Defaults** -> **Appearance** to use `JetBrainsMono Nerd Font Mono` and point the background to `~/.config/fastfetch/background.jpg`.

### Method 2: For Antigravity AI Users 🤖
If you use the Antigravity AI coding assistant, you can install this entire setup as a "Skill".
1. Clone this repository and copy the `SKILL.md` file and `resources/` folder into your local `~/.gemini/config/skills/cyberpunk-terminal-ricer` directory.
2. Open Antigravity and simply say: *"Apply the Cyberpunk Terminal setup"*
3. Your AI agent will read the skill instructions and automatically configure your JSON settings, move the files, and install everything for you!

### Method 3: Manual Installation
If you prefer doing things by hand after cloning the repository:
1. Copy `resources/config.jsonc` and `resources/wolf.txt` to `~/.config/fastfetch/`.
2. Add `oh-my-posh init pwsh --config 'https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/catppuccin_mocha.omp.json' | Invoke-Expression` to your `~/Documents/PowerShell/Microsoft.PowerShell_profile.ps1`.
3. Add `fastfetch` to the end of that same profile.

---

## 📂 Project Structure
Recruiters and contributors love a clean repository. Here is how the project is structured:
```text
Developer-Terminal-Setup/
├── .github/workflows/  # CI syntax & config validation
├── install.ps1         # The automated PowerShell installer
├── SKILL.md            # Automated instructions for the Antigravity AI
├── LICENSE             # MIT License
├── resources/          # Configuration assets
│   ├── background.jpg  # The 4K Cyberpunk City wallpaper
│   ├── preview.png     # Terminal screenshot preview
│   ├── wolf.txt        # The custom Braille Wolf Fastfetch ASCII art
│   └── config.jsonc    # The Fastfetch module configuration
└── README.md           # You are reading this!
```

---

## 🎨 Customization
Want to make it your own? 
- You can easily swap out the `~/.config/fastfetch/background.jpg` with any wallpaper of your choice.
- Edit `~/.config/fastfetch/wolf.txt` to replace the Wolf ASCII art with your own custom logo! Just be sure to use Fastfetch color codes like `$1`, `$2`, etc., to keep the Catppuccin color matching.

---
*Built to make the Windows developer experience beautiful.*
