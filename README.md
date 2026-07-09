# 🌸 Mika

Mika is a cute, themed CLI package manager wrapper that unifies package maintenance. It simplifies managing and tracking apps installed via multiple backends (`apt`, `pacman`, `snap`, `flatpak`, and custom GitHub releases) alongside their systemd services under a single, smart tool.

✨ **[View Deployed Landing Page & Docs](https://local-over.github.io/mika/)**

<p align="center">
  <img src="landing/logo.png" alt="Mika Logo" width="200"/>
</p>

## ✨ Features

- **Unified Maintenance**: Keeps track of apps installed from all backends (apt, pacman, snap, flatpak, GitHub binaries) in a clean local database.
- **Service Management**: Control, restart, enable, or disable systemd services associated with your installed apps directly from the same interface.
- **TUI Menu**: Side-by-side retro pixel-art mascot avatar.
- **Unified Search**: Search and install packages across all active backends simultaneously.
- **Tool Installer**: Configure/install `flatpak`, `snap`, `wine`, and `yay` directly from settings.
- **GitHub Releases**: Search repositories and download binaries/AppImages to your system.
- **Silent Logs**: Keeps terminal output clean by redirecting install logs to the background.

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
