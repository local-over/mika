<p align="center">
  <img src="assets/mika-banner.png" alt="Mika" width="600"/>
</p>

<h1 align="center">Mika 🐱</h1>

<p align="center">
  <em>a cute little package manager wrapper for your terminal</em>
</p>

<p align="center">
  <a href="#install">Install</a> •
  <a href="#usage">Usage</a> •
  <a href="#themes">Themes</a> •
  <a href="#custom-themes">Make Your Own Theme</a> •
  <a href="#support">Support</a>
</p>

---

## what is this?

Mika is a single-file bash script that wraps `apt`, `pacman`, `snap`, and `flatpak` into one pretty command. Think of it like neofetch but for installing stuff — pure bash, zero dependencies, just vibes.

Instead of remembering which package manager has what, you just ask Mika. She searches everything, shows you a nice table, and lets you pick. Done.

Oh, and she has a cute ASCII art character with different expressions. Because why not.

## screenshots

<!-- Add your screenshots here! -->
<!-- ![Mika TUI](assets/screenshots/tui.png) -->
<!-- ![Search results](assets/screenshots/search.png) -->
<!-- ![Themes](assets/screenshots/themes.png) -->

*screenshots coming soon — trust me it's cute*

## install

The fast way:

```bash
curl -sL https://raw.githubusercontent.com/local-over/mika/main/install.sh | bash
```

Or if you don't trust piping to bash (fair):

```bash
git clone https://github.com/local-over/mika && cd mika && chmod +x install.sh && ./install.sh
```

That's it. No pip, no npm, no cargo, no nothing. It's a bash script.

## usage

### interactive mode

Just run:

```bash
mika
```

This opens the full TUI with Mika's ASCII art character, animated menus, the whole thing. Poke around, it's fun.

### quick search

```bash
mika firefox
```

Searches across all your package backends at once, throws the results into a pretty table, and lets you pick what to install. No fuss.

### direct install / remove

```bash
mika install neovim
mika remove neovim
```

When you know what you want and don't need the fancy stuff.

### manage services

```bash
mika services
```

Start, stop, enable, disable systemd services without googling the `systemctl` syntax for the 400th time.

### install from github

```bash
mika github local-over/mika
```

Grabs the latest release from a GitHub repo and installs it. Handy for all those tools that aren't in any package manager yet.

### view logs

```bash
mika logs
```

Every install gets logged, but the logs stay out of your face during the actual install (you get a cute animated spinner instead of a wall of text). Check them here when you need to debug something.

### switch themes

```bash
mika theme sakura
mika theme catppuccin
mika theme dracula
```

Three themes ship out of the box:

| Theme | Vibe |
|-------|------|
| **sakura** 🌸 | pink, soft, default |
| **catppuccin** 🐈 | you already know |
| **dracula** 🧛 | dark and moody |

## themes

Mika uses 256-color terminal codes so themes look good basically everywhere. Each theme is a tiny `.conf` file with shell variables — nothing complicated.

### custom themes

Making your own theme is stupid easy:

1. Go to `~/.mika/themes/`
2. Copy any existing `.conf` file
3. Change the color values
4. Run `mika theme your-theme-name`

Theme files are just shell variables with 256-color codes. Something like:

```bash
PRIMARY=205
SECONDARY=168
ACCENT=213
BG=235
TEXT=255
```

That's the whole format. Go wild.

## how it works

Mika is a single bash file. No Python runtime, no node_modules black hole, no compilation step. It detects which package managers you have installed and searches all of them when you ask for something. Results get merged into one table so you can compare across backends.

During installs, the actual package manager output gets redirected to a log file while Mika shows you a cute spinner animation instead. Because nobody wants to watch dpkg unpack 200 files in real time.

## contributing

PRs welcome! It's all bash, so you can read the whole thing in one sitting. If you make a cool theme, definitely submit it.

## support the project ❤️

Mika is part of the **DARE Project**. If you wanna support development:

**USDT (TON Network):**
```
UQBEJwLa4EGPRmUKw4O1i9d_JjJGmjkJ2myqR5lborzgceT-
```

Even a small amount helps keep this going. Thank you 🙏

## license

MIT — do whatever you want with it.

---

<p align="center">
  made with ☕ by <a href="https://github.com/local-over">Hassan Elkady</a>
</p>
