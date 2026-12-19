# Setup Guide

This document describes how to set up the development environment on **macOS** and **Linux**.

## Quick Start

```bash
cd ~/dev
# 1. Install dependencies (platform-specific)
# 2. Deploy config files
bash copy-config
# 3. Open Neovim and let lazy.nvim install plugins
nvim "+Lazy! sync" +qa
```

---

## macOS Setup

### Prerequisites
- [Homebrew](https://brew.sh/) — package manager for macOS

### Run Scripts

| Script | Description | macOS |
|--------|-------------|-------|
| `runs/fonts` | Install CascadiaMono Nerd Font | ✅ Works |
| `runs/neovim` | Install Neovim | ✅ Uses `brew install neovim` |
| `runs/nvm` | Install Node Version Manager | ✅ Works |
| `runs/starship` | Install Starship prompt | ✅ Works |
| `runs/zsh` | Install Zsh + Oh My Zsh | ⚠️ Uses `apt` — install manually via `brew install zsh` |
| `runs/zsh-plug` | Install Zsh plugins | ✅ Works |
| `runs/utils` | Install utilities (htop, bat) | ⚠️ Uses `apt` — use `brew install htop bat` |
| `runs/i3` | Install i3 window manager | ❌ Not applicable (use Aerospace instead) |
| `runs/packer` | Install packer.nvim | ✅ But we use lazy.nvim now (migrated) |

### macOS-Specific Configs
- **Window Manager**: [`env/.config/aerospace/aerospace.toml`](env/.config/aerospace/aerospace.toml) — [Aerospace](https://github.com/nikitabobko/AeroSpace) tiling WM config
- **Terminal**: Config is in `.zshrc` / `.zprofile`

### Quick macOS Install

```bash
# Install Homebrew (if not installed)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install core tools
brew install neovim zsh starship htop bat

# Install fonts
bash runs/fonts

# Set up Zsh
bash runs/zsh        # or: brew install zsh && sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
bash runs/zsh-plug

# Set up Node
bash runs/nvm

# Deploy configs
bash copy-config

# Install Neovim plugins
nvim "+Lazy! sync" +qa
```

---

## Linux Setup

### Prerequisites
- `sudo` access
- `apt` package manager (Debian/Ubuntu-based)

### Run Scripts

| Script | Description | Linux |
|--------|-------------|-------|
| `runs/fonts` | Install CascadiaMono Nerd Font | ✅ Works |
| `runs/neovim` | Install Neovim from source | ✅ Builds from `neovim/neovim` master |
| `runs/nvm` | Install Node Version Manager | ✅ Works |
| `runs/starship` | Install Starship prompt | ✅ Works |
| `runs/zsh` | Install Zsh + Oh My Zsh | ✅ Uses `apt` |
| `runs/zsh-plug` | Install Zsh plugins | ✅ Works |
| `runs/utils` | Install utilities (htop, bat) | ✅ Uses `apt` |
| `runs/i3` | Install i3 + rofi | ✅ Uses `apt` |
| `runs/packer` | Install packer.nvim | ✅ But we use lazy.nvim now (migrated) |

### Linux-Specific Configs
- **Window Manager**: [`env/.config/i3/config`](env/.config/i3/config) — i3 WM config
- **Launcher**: [`env/.config/rofi/config.rasi`](env/.config/rofi/config.rasi) — rofi launcher config
- **Polybar**: [`env/.config/polybar/`](env/.config/polybar/) — status bar config
- **Terminal Colors**: [`env/.Xresources`](env/.Xresources) — X11 terminal colors

### Quick Linux Install

```bash
# Update and install system packages
sudo apt update
sudo apt install -y git curl wget zsh cmake gettext lua5.1 liblua5.1-0-dev \
  htop bat i3 rofi polybar

# Install fonts
bash runs/fonts

# Install Neovim (from source)
bash runs/neovim

# Set up Zsh
bash runs/zsh
bash runs/zsh-plug

# Set up Node
bash runs/nvm

# Deploy configs
bash copy-config

# Install Neovim plugins
nvim "+Lazy! sync" +qa
```

---

## Platform Differences Summary

| Component | macOS | Linux |
|-----------|-------|-------|
| Package manager | `brew` | `apt` |
| Window manager | Aerospace (`.config/aerospace/`) | i3 (`.config/i3/`) |
| Launcher | macOS Spotlight / Raycast | rofi (`.config/rofi/`) |
| Status bar | macOS menu bar | polybar (`.config/polybar/`) |
| Terminal colors | Terminal.app / iTerm2 colors | Xresources (`.Xresources`) |
| Neovim install | `brew install neovim` | Build from source |
| Clipboard | `pbcopy`/`pbpaste` | `xclip`/`xsel` |
| File paths | `/opt/homebrew/...` | `/usr/...` |

## Post-Install

1. **Neovim plugins**: After running `copy-config`, open Neovim and run `:Lazy sync` to install all plugins
2. **LSP servers**: Open a file and Mason will auto-install configured LSPs, or run `:MasonInstall marksman tailwindcss ts_ls yamlls html jsonls cssls clangd`
3. **Set default shell**: `chsh -s $(which zsh)` (Linux) or System Settings → Users → Advanced Options (macOS)
4. **Restart terminal** to apply all changes
