# index-caelestia

My personal **Hyprland + Caelestia + Quickshell** rice — a customized desktop based on
and **inspired by [Caelestia](https://caelestia.dev)** ([caelestia-shell](https://github.com/caelestia/caelestia-shell)).

![Live desktop preview](preview.png)

It is the exact desktop used in my custom **jone OS** Arch Linux ISO: a notch pill,
custom Quickshell dashboard/launcher/lock screen, desktop widgets (calendar, weather,
CPU/RAM/disk, media), curated themes and fonts, a Wallhaven wallpaper picker, and a
complete offline user manual.

> **Attribution:** This rice is inspired by and builds upon **Caelestia** by the Caelestia
> team, **Quickshell**, **Hyprland**, and the upstream dotfiles. See [ATTRIBUTION.md](ATTRIBUTION.md).
> This is my personal configuration fork, not an official Caelestia distribution.

---

## What's in here

| Path | Contents |
|---|---|
| `config/caelestia/` | Caelestia user config (`shell.json`, `widgets.json`, `hypr-vars.lua`, `hypr-user.lua`, `wallhaven.jsonc`, `lock-greeting.json`, optional lid config) |
| `config/hypr/` | Full Hyprland Lua config (keybinds, rules, animations, decorations, gestures, execs, theme/scheme) |
| `config/quickshell/caelestia/` | My customized Quickshell fork (notch pill, dashboard, launcher, lock, widgets, services) |
| `dots/` | App dotfiles (`btop`, `fastfetch`, `fish`, `foot`, `micro`, `thunar`, `uwsm`, `starship.toml`) |
| `bin/` | Helper scripts (`wallhaven-fetch`, `wallhaven-browse`, `backlight-dim`) |
| `manual/` | Full user manual — `index.html`, `jone-OS-Manual.pdf`, `jone-help` cheat sheet |
| `pkg/` | `pkg-core.txt` and `pkg-aur.txt` — the exact approved package sets |
| `install.sh` | Deploy all configs to `~/.config` (with automatic backups) |
| `download-wallpapers.sh` | **Optional** download of the full wallpaper collection from GitHub Releases |

No personal files, SSH keys, browser profiles, passwords, API keys, or hardware-specific
monitor/GPU settings are included — screen and GPU are auto-detected.

---

## Quick install

Requires **Hyprland**, **uwsm**, **Caelestia** (`caelestia-shell`, `caelestia-cli`),
**Quickshell**, and **matugen** (see `pkg/` for the full list).

```bash
git clone https://github.com/web-ind3x/index-caelestia.git
cd index-caelestia

# Install configs, dots, helper scripts and manual (backs up existing configs)
./install.sh

# OPTIONAL: download my full wallpaper collection (~1.85 GB from GitHub Releases)
./install.sh --wallpapers
```

Then log out and log back in (or reboot) so `uwsm`/SDDM picks up the new Hyprland config.

### Wallpapers are optional

The repository itself intentionally stays small. My entire wallpaper collection
(**753 static + 17 animated**, organized by theme) is hosted as **optional GitHub Release
assets**, split into two archives:

```bash
./download-wallpapers.sh              # all wallpapers (~1.85 GB)
./download-wallpapers.sh --static     # static only (~1.38 GB)
./download-wallpapers.sh --animated   # animated only (~470 MB)
```

They extract to `~/Pictures/Wallpapers/<category>/`. Files with `college` in their name
are excluded. Credit for the base collection goes to
[michaelScopic/Wallpapers](https://github.com/michaelScopic/Wallpapers) and r/unixporn;
additional wallpapers are from Wallhaven.

You can also grab the archives manually from the
[Releases page](https://github.com/web-ind3x/index-caelestia/releases/latest).

---

## Keybinds & manual

- Press **Super** for the launcher/notch dropdown.
- **Super + Alt + G** opens the Wallhaven wallpaper picker.
- Run `jone-help` in a terminal for the full categorized keybind cheat sheet.
- Full manual: `manual/index.html` (open in a browser, searchable),
  `manual/jone-OS-Manual.pdf` (printable), or `~/Desktop/jone-OS-Manual.pdf` after install.

---

## Approved apps only

Steam, Heroic Games Launcher, Zen Browser, WhatsApp, Telegram, ArtCraft Launcher,
KDE Connect — plus desktop/rice support packages (Hyprland, uwsm, Caelestia, Quickshell,
PipeWire, NetworkManager, Bluetooth, foot, Thunar, btop, fastfetch, screenshot/clipboard
tools, themes, fonts, CLI basics).

Firefox, Equibop, Audiorelay, Spotify/Spicetify, Discord/Vesktop and other third-party
apps are **not** included.

---

## Credits & attribution

- **[Caelestia](https://caelestia.dev)** — the desktop shell, Lua config style, and visual
  design that inspired this rice. The Quickshell code here is a personalized fork of the
  Caelestia shell with custom notch/dashboard/launcher tweaks.
- **[Quickshell](https://quickshell.outfoxxed.me/)** — the QML framework powering the shell.
- **[Hyprland](https://hyprland.org/)** — the Wayland compositor.
- **[michaelScopic/Wallpapers](https://github.com/michaelScopic/Wallpapers)** and Wallhaven —
  wallpaper collection (optional download).
- See [ATTRIBUTION.md](ATTRIBUTION.md) for details.
