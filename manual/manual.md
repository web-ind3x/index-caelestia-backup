# jone OS — User Manual

Hyprland + Caelestia + Quickshell. Built for friends — no prior Arch knowledge needed.

## First 5 minutes: how to navigate

**Super** means the Windows/Super key. It is the main modifier for almost everything.

1. **Open an app:** tap **Super** once. The Caelestia launcher appears — just start typing
   (e.g. `zen`, `steam`, `heroic`, `whatsapp`, `telegram`, `artcraft`), use **↑/↓** and **Enter**.
   Press **Esc** to close.
2. **Move between workspaces:** **SUPER + 1…9 / 0** jumps to workspace 1–10.
   Use **SUPER + mouse scroll** or **SUPER + PgUp/PgDn** to step through them.
   On a touchpad, **4-finger horizontal swipe** changes workspace.
3. **Move a window:** hold **SUPER + Left Mouse** and drag from anywhere on the window,
   or **SUPER + SHIFT + Arrow** to nudge it to another monitor/workspace.
   **SUPER + Right Mouse** drag resizes.
4. **The Notch Pill (top-center):** hover the top-center edge to make the notch peek down;
   click or drag down to open the **Dashboard** (quick settings, media, performance,
   brightness/volume, widgets). Moving to the **top-right corner** opens the **Sidebar**.
5. **Special workspaces** are sticky "drawer" desktops:
   **SUPER + S** scratchpad, **SUPER + M** music, **SUPER + D** chat,
   **SUPER + R** todo, **CTRL + SHIFT + Escape** system monitor.
   Press the same combo again to hide them.
6. **Lock / sleep / power:** **SUPER + L** locks, **SUPER + SHIFT + L** sleeps,
   **CTRL + ALT + Delete** opens the session menu (logout, reboot, shutdown).
7. **Change wallpaper:** **SUPER + ALT + W** fetches a random Wallhaven wallpaper;
   **SUPER + ALT + G** opens the visual Wallhaven picker.
8. **Clipboard & emoji:** **SUPER + V** clipboard history, **SUPER + .** emoji picker.

**Touchpad gestures (3/4 fingers):** 3-finger up = special workspace, 3-finger down =
scratchpad toggle, 4-finger horizontal swipe = switch workspace, 4-finger down = sleep.

## Included apps — quick guide

| App | What it's for |
|---|---|
| **Zen Browser** (`SUPER + W`) | Default web browser; clean, themed to match Caelestia |
| **Steam** | Game library (launcher in app menu / launcher) |
| **Heroic Games Launcher** | GOG / Epic / Amazon Games launcher |
| **WhatsApp** | Chat; auto-grouped into the Chat special workspace (`SUPER + D`) |
| **Telegram** | Chat; also grouped into the Chat special workspace |
| **ArtCraft Launcher** | Custom app/game launcher from the ArtCraft suite |
| **KDE Connect** | Pair your phone (`kdeconnect` in app menu) — also powers the phone battery widget on the desktop |
| **Caelestia Shell** | Notch pill, desktop widgets, launcher, sidebar, lock screen and system dashboard |
| **foot / Thunar / btop / fastfetch** | Terminal, file manager, system monitor, system info |

## Troubleshooting

| Problem | Fix |
|---|---|
| Panel/widgets glitched or disappeared | **CTRL + SUPER + ALT + R** restarts the Quickshell panel |
| Panel completely stuck | **CTRL + SUPER + SHIFT + R** kills it, then **SUPER + L** restores lock/shell |
| Need to reboot, shut down or log out | **CTRL + ALT + Delete** opens the session menu |
| Wi-Fi not connected | Click the network icon in the notch dashboard, or run `nmtui` in a terminal |
| Wallpaper / colors look wrong | Run `caelestia scheme set -n caelestia` and `caelestia shell -d` |
| Where are my configs? | `~/.config/caelestia/` (rice settings), `~/.config/hypr/` (Hyprland), `~/.config/quickshell/caelestia/` (custom shell), `~/.config/caelestia/hypr-user.lua` (personal tweaks) |
| Full keybind help in terminal | Run `jone-help` (or `jone-help keys`, `jone-help apps`, `jone-help wifi`) |

## Complete keybind reference

### Shell & Panels

| Keys | What it does |
|---|---|
| `CTRL + ALT + C` | Clear all notifications (even when locked) |
| `CTRL + ALT + Delete` | Open session menu (lock, sleep, reboot, shutdown) |
| `CTRL + SUPER + SHIFT + R` | Kill Quickshell panel |
| `SUPER + K` | Toggle launcher, dashboard and OSD together |
| `SUPER + L` | Lock screen |
| `SUPER + N` | Toggle sidebar |

### Workspaces

| Keys | What it does |
|---|---|
| `CTRL + SHIFT + Escape` | Toggle system monitor workspace (btop) |
| `CTRL + SUPER + 0` | Switch to workspace group 10 |
| `CTRL + SUPER + 1` | Switch to workspace group 1 |
| `CTRL + SUPER + 2` | Switch to workspace group 2 |
| `CTRL + SUPER + 3` | Switch to workspace group 3 |
| `CTRL + SUPER + 4` | Switch to workspace group 4 |
| `CTRL + SUPER + 5` | Switch to workspace group 5 |
| `CTRL + SUPER + 6` | Switch to workspace group 6 |
| `CTRL + SUPER + 7` | Switch to workspace group 7 |
| `CTRL + SUPER + 8` | Switch to workspace group 8 |
| `CTRL + SUPER + 9` | Switch to workspace group 9 |
| `CTRL + SUPER + ALT + 0` | Move window to workspace group 10 |
| `CTRL + SUPER + ALT + 1` | Move window to workspace group 1 |
| `CTRL + SUPER + ALT + 2` | Move window to workspace group 2 |
| `CTRL + SUPER + ALT + 3` | Move window to workspace group 3 |
| `CTRL + SUPER + ALT + 4` | Move window to workspace group 4 |
| `CTRL + SUPER + ALT + 5` | Move window to workspace group 5 |
| `CTRL + SUPER + ALT + 6` | Move window to workspace group 6 |
| `CTRL + SUPER + ALT + 7` | Move window to workspace group 7 |
| `CTRL + SUPER + ALT + 8` | Move window to workspace group 8 |
| `CTRL + SUPER + ALT + 9` | Move window to workspace group 9 |
| `CTRL + SUPER + Left` | Previous workspace |
| `CTRL + SUPER + Right` | Next workspace |
| `CTRL + SUPER + SHIFT + Down` | Move window back from the special workspace |
| `CTRL + SUPER + SHIFT + Left` | Move window to previous workspace |
| `CTRL + SUPER + SHIFT + Right` | Move window to next workspace |
| `CTRL + SUPER + SHIFT + Up` | Move active window to the special (scratchpad) workspace |
| `CTRL + SUPER + Scroll Down` | Next workspace group |
| `CTRL + SUPER + Scroll Up` | Previous workspace group |
| `SUPER + 0` | Switch to workspace 10 |
| `SUPER + 1` | Switch to workspace 1 |
| `SUPER + 2` | Switch to workspace 2 |
| `SUPER + 3` | Switch to workspace 3 |
| `SUPER + 4` | Switch to workspace 4 |
| `SUPER + 5` | Switch to workspace 5 |
| `SUPER + 6` | Switch to workspace 6 |
| `SUPER + 7` | Switch to workspace 7 |
| `SUPER + 8` | Switch to workspace 8 |
| `SUPER + 9` | Switch to workspace 9 |
| `SUPER + ALT + 0` | Move window to workspace 10 |
| `SUPER + ALT + 1` | Move active window to workspace 1 |
| `SUPER + ALT + 2` | Move active window to workspace 2 |
| `SUPER + ALT + 3` | Move active window to workspace 3 |
| `SUPER + ALT + 4` | Move active window to workspace 4 |
| `SUPER + ALT + 5` | Move active window to workspace 5 |
| `SUPER + ALT + 6` | Move active window to workspace 6 |
| `SUPER + ALT + 7` | Move active window to workspace 7 |
| `SUPER + ALT + 8` | Move active window to workspace 8 |
| `SUPER + ALT + 9` | Move active window to workspace 9 |
| `SUPER + ALT + PgDn` | Move window to next workspace |
| `SUPER + ALT + PgUp` | Move window to previous workspace |
| `SUPER + ALT + S` | Move active window to the special (scratchpad) workspace |
| `SUPER + ALT + Scroll Down` | Move window to next workspace |
| `SUPER + ALT + Scroll Up` | Move window to previous workspace |
| `SUPER + D` | Toggle chat workspace (WhatsApp / Telegram) |
| `SUPER + Down` | Focus the window down |
| `SUPER + Left` | Focus the window left |
| `SUPER + M` | Toggle music workspace |
| `SUPER + PgDn` | Next workspace |
| `SUPER + PgUp` | Previous workspace |
| `SUPER + R` | Toggle todo workspace |
| `SUPER + Right` | Focus the window right |
| `SUPER + S` | Toggle special (scratchpad) workspace |
| `SUPER + SHIFT + Down` | Move the active window down (to another monitor/workspace) |
| `SUPER + SHIFT + Left` | Move the active window left (to another monitor/workspace) |
| `SUPER + SHIFT + Right` | Move the active window right (to another monitor/workspace) |
| `SUPER + SHIFT + Up` | Move the active window up (to another monitor/workspace) |
| `SUPER + Scroll Down` | Next workspace |
| `SUPER + Scroll Up` | Previous workspace |
| `SUPER + Up` | Focus the window up |

### Window Groups

| Keys | What it does |
|---|---|
| `ALT + TAB` | Cycle to next window |
| `CTRL + ALT + TAB` | Cycle to next window group |
| `CTRL + SHIFT + ALT + TAB` | Cycle to previous window group |
| `SHIFT + ALT + TAB` | Cycle to previous window |
| `SUPER + ,` | Group / ungroup active window |
| `SUPER + SHIFT + ,` | Lock active window group |
| `SUPER + U` | Remove window from its group |

### Window Management

| Keys | What it does |
|---|---|
| `CTRL + SUPER + ALT + \` | Reset window to normal size and center it |
| `CTRL + SUPER + \` | Center active window |
| `SUPER + -` | Shrink window width |
| `SUPER + =` | Grow window width |
| `SUPER + ALT + Down` | Grow window height |
| `SUPER + ALT + F` | Toggle maximized (keeps titlebar/borders) |
| `SUPER + ALT + Left` | Shrink window width |
| `SUPER + ALT + Right` | Grow window width |
| `SUPER + ALT + Space` | Toggle floating / tiled |
| `SUPER + ALT + Up` | Shrink window height |
| `SUPER + ALT + \` | Turn active window into Picture-in-Picture (always on top) |
| `SUPER + F` | Toggle true fullscreen |
| `SUPER + Left Mouse Drag` | Move a window by dragging from any spot |
| `SUPER + P` | Pin / unpin active window on top |
| `SUPER + Q` | Close active window |
| `SUPER + Right Mouse Drag` | Resize a window by dragging |
| `SUPER + SHIFT + -` | Shrink window height |
| `SUPER + SHIFT + =` | Grow window height |
| `SUPER + X` | Resize active window with keyboard/mouse |
| `SUPER + Z` | Drag-move active window with keyboard/mouse |

### Apps

| Keys | What it does |
|---|---|
| `CTRL + ALT + V` | Open audio mixer (pwvucontrol) |
| `SUPER + C` | Open editor (micro in terminal) |
| `SUPER + E` | Open file manager (Thunar) |
| `SUPER + T` | Open terminal (foot) |
| `SUPER + W` | Open browser (Zen Browser) |

### Screenshots & Recording

| Keys | What it does |
|---|---|
| `CTRL + ALT + R` | Start / stop screen recording |
| `PrintScreen` | Take a screenshot |
| `SUPER + ALT + R` | Record screen with audio |
| `SUPER + SHIFT + ALT + R` | Record a selected screen region |
| `SUPER + SHIFT + ALT + S` | Select a screen region to capture |
| `SUPER + SHIFT + C` | Pick a color from the screen |
| `SUPER + SHIFT + S` | Freeze screen for screenshot selection |

### Media & Volume

| Keys | What it does |
|---|---|
| `CTRL + SUPER + -` | Previous media track |
| `CTRL + SUPER + =` | Next media track |
| `CTRL + SUPER + Backspace` | Stop media |
| `CTRL + SUPER + Space` | Play / pause media |
| `SUPER + SHIFT + M` | Mute / unmute speakers |
| `XF86AudioMicMute` | Mute / unmute microphone (media key) |
| `XF86MonBrightnessDown` | Brightness down (media key) |
| `XF86MonBrightnessUp` | Brightness up (media key) |

### Clipboard & Emoji

| Keys | What it does |
|---|---|
| `SUPER + .` | Open emoji picker |
| `SUPER + ALT + V` | Delete latest clipboard entry |
| `SUPER + V` | Open clipboard history |

### System & Shell Recovery

| Keys | What it does |
|---|---|
| `CTRL + SUPER + ALT + R` | Restart Quickshell panel (fixes glitched UI) |
| `SUPER + ALT + L` | Restart shell and lock screen |
| `SUPER + SHIFT + L` | Suspend / hibernate |

### Custom Extras

| Keys | What it does |
|---|---|
| `SUPER + ALT + G` | Open the Wallhaven wallpaper picker |
| `SUPER + ALT + W` | Fetch and set a random Wallhaven wallpaper |
