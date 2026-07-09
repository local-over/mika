# 🌸 Mika

Mika is a cute, themed CLI wrapper for system package managers (`apt`, `pacman`, `snap`, `flatpak`). It brings unified app management, system service control, and GitHub installations into a terminal user interface (TUI).

<p align="center">
  <img src="landing/logo.png" alt="Mika Logo" width="200"/>
</p>

## ✨ Features

- **TUI Menu**: Side-by-side retro pixel-art mascot avatar.
- **Unified Search**: Search and install packages across `apt`, `pacman`, `snap`, and `flatpak` simultaneously.
- **App Tracker**: Database tracking only what you install via Mika (no system clutter).
- **Tool Installer**: Install/enable `flatpak`, `snap`, `wine`, and `yay` directly from the TUI settings.
- **GitHub releases**: Search and install binaries/AppImages directly from GitHub.
- **Service manager**: Enable, disable, start, and stop systemd units.
- **Logs**: Messy logs are redirected to background log files.

## 🚀 Installation

```bash
curl -sL https://raw.githubusercontent.com/local-over/mika/main/install.sh | bash
```

*Ensure `~/.local/bin` is in your `$PATH`.*

## ⌨️ CLI Usage

```bash
mika                    # Open TUI menu
mika <query>            # Quick search & install
mika install <pkg>      # Direct install
mika remove <pkg>       # Uninstall
mika services           # Service manager
mika logs               # Open log folder
mika github <user/repo> # Install from GitHub
mika theme <name>       # Change theme
```

## 🎨 Themes

Change themes using `mika theme <name>`:
- `sakura` (Default)
- `nord`
- `catppuccin`
- `dracula`
- `gruvbox`
- `tokyonight`
- `rosepine`
- `minimal`

Define custom themes in `~/.mika/themes/yourtheme.conf`.

## 💖 Support

Mika is part of the **DARE Project** created by **Hassan Elkady**.

**USDT (TON Network)**: `UQBEJwLa4EGPRmUKw4O1i9d_JjJGmjkJ2myqR5lborzgceT-`

## 📄 License

MIT
