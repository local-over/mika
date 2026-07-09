# Mika

Mika is a clean, themed CLI package manager wrapper that unifies package maintenance. It simplifies managing and tracking apps installed via multiple backends (apt, pacman, snap, flatpak, and GitHub releases) alongside their services under a single tool.

[View Deployed Landing Page & Docs](https://local-over.github.io/mika/)

<p align="center">
  <img src="landing/logo.png" alt="Mika Logo" width="200"/>
</p>

## Features

- **Unified Maintenance**: Keeps track of apps installed from all backends (apt, pacman, snap, flatpak, GitHub binaries) in a clean local database.
- **Service Management**: Control, restart, enable, or disable systemd services associated with your installed apps directly from the TUI.
- **TUI Menu**: Side-by-side retro pixel-art mascot avatar.
- **Unified Search**: Search and install packages across all active backends simultaneously.
- **Tool Installer**: Configure/install Flatpak, Snap, Wine, and Yay directly from settings.
- **GitHub Releases**: Search repositories and download binaries/AppImages directly to your system.
- **Silent Logs**: Keeps terminal output clean by redirecting install logs to the background.

## Installation

```bash
curl -sL https://raw.githubusercontent.com/local-over/mika/master/install.sh | bash
```

*Ensure `~/.local/bin` is in your `$PATH`.*

## CLI Usage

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

## Themes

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

## License

MIT
