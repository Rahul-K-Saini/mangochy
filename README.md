# Mangochy

**Omarchy** reimagined for **CachyOS** + **MangoWM** + **Fish** — a lightweight, keyboard-first, feature-rich Wayland desktop with 24 live-switching themes, dynamic menus, web apps, smart TUI launchers, and full screenshot/recording workflows.

> **Mangochy** = **Mango**WM + Omar**chy** + Ca**chy**OS

---

## Why Mangochy?

| Component | Omarchy (Arch + Hyprland) | Mangochy (CachyOS + MangoWM) |
|---|---|---|
| Base OS | Arch Linux + custom ISO | **CachyOS** (uses native repos & `pacman`) |
| Compositor | Hyprland (C++ heavy) | **MangoWM** (dwl-based, scenefx, ultra-lightweight) |
| Workspaces | Workspaces | **Tags (1–9)** + **Special Tag 0** + **Workspace Overview** |
| Status Bar | Quickshell | **Waybar 0.16+** (Omarchy-style layout, collapsible tray, hover tooltips, `ext/workspaces`) |
| Launcher / Menus | Walker / Elephant / Quickshell | **Fuzzel** (instant Wayland layer-shell menus) |
| Notifications | Quickshell | **Mako** (with Do Not Disturb + Waybar indicator) |
| OSD | Quickshell / SwayOSD | **SwayOSD** (with `wpctl` / `brightnessctl` fallback) |
| Terminal | Ghostty / Alacritty / Foot | **Foot** (live OSC palette re-coloring on theme switch) |
| Shell | Bash | **Fish** (fast startup, Starship, Zoxide, FZF, eza, bat) |
| Lock & Idle | Hyprlock / Hypridle | **Hyprlock** + **Swayidle** + **wlopm** |
| Capture | Grim + Slurp + Satty + GSR | **Grim + Slurp + Satty + wf-recorder / GSR + Tesseract OCR** |
| Themes | 24 Omarchy palettes | **All 24 palettes** live-reloaded across every tool |

---

## Quick Install (CachyOS / Arch)

```bash
git clone https://github.com/Rahul-K-Saini/mangochy.git
cd mangochy
./install.sh
```

### Installer Options

```bash
./install.sh --config-only          # Skip pacman/sudo/systemctl/chsh; symlink repo & apply configs only
./install.sh --link                 # Symlink checkout into ~/.local/share/mangochy instead of copying
./install.sh --theme catppuccin     # Apply a specific initial theme (default: tokyo-night)
./install.sh --yes                  # Non-interactive install (--noconfirm for pacman)
```

After installation:
1. Select **Mango** in your display manager (or run `mango` from a TTY).
2. Press **`Super + Space`** for the Mangochy menu.
3. Press **`Super + K`** for the interactive keybindings cheatsheet.

> All packages in `install/packages.txt` are available directly from official CachyOS / Arch repositories — **no AUR helper required**.

---

## Keybindings

### Apps
| Shortcut | Action |
|---|---|
| `Super + Return` | Terminal (`foot`) |
| `Super + Alt + Return` | Floating terminal |
| `Super + \`` | Quake drop-down console (named scratchpad) |
| `Super + Shift + B` | Browser (`chromium`) |
| `Super + Shift + Alt + B` | Private browser |
| `Super + Shift + F` | File manager (`nautilus`) |
| `Super + Alt + Shift + F` | Terminal file manager (`yazi`) |
| `Super + Shift + N` | Editor (`nvim`) |
| `Super + Shift + T` | Activity monitor (`btop`) |
| `Super + Shift + G` | Git client (`lazygit`) |
| `Super + Shift + A` | Audio mixer (`wiremix`) |
| `Super + Shift + I` | Wi-Fi manager (`impala`) |
| `Super + B` | Bluetooth manager (`bluetui`) |
| `XF86Calculator` | Calculator |

### Menus & Pickers
| Shortcut | Action |
|---|---|
| `Super + Space` | Mangochy main menu |
| `Super + Alt + Space` | Application launcher (`fuzzel`) |
| `Super + Esc` / `XF86PowerOff` | System / power menu |
| `Super + K` | Keybindings cheatsheet |
| `Super + Ctrl + T` | Theme switcher (24 themes) |
| `Super + Ctrl + W` | Background / wallpaper switcher |
| `Super + Ctrl + C` | Capture menu |
| `Super + Ctrl + O` | Toggle menu |
| `Super + Ctrl + S` | Setup menu |
| `Super + Ctrl + V` | Clipboard history (`cliphist`) |
| `Super + Ctrl + E` | Emoji picker |

### Windows, Layouts & Groups
| Shortcut | Action |
|---|---|
| `Super + W` / `Super + Q` | Close window |
| `Super + Shift + Q` | Force kill window |
| `Ctrl + Alt + Delete` | Close all visible windows on active monitor |
| `Super + T` | Toggle floating |
| `Super + Alt + T` | Center floating window |
| `Super + F` | Fullscreen |
| `Super + Ctrl + F` | Tiled / fake fullscreen |
| `Super + Alt + F` | Maximize (keep top bar) |
| `Super + O` | Pin window across all tags |
| `Super + Shift + O` | Toggle always-on-top overlay |
| `Super + J` | Toggle dwindle split direction |
| `Super + L` | Cycle tag layout |
| `Super + Alt + L` | Pick tag layout from menu |
| `Super + P` | Cycle scroller width preset |
| `Super + Arrow` | Focus window in direction |
| `Super + Shift + Arrow` | Swap window in direction |
| `Super + Ctrl + Shift + Arrow` | Move window in direction |
| `Alt + Tab` / `Alt + Shift + Tab` | Overview window switcher |
| `Super + -` / `=` | Shrink / expand width |
| `Super + Shift + -` / `=` | Shrink / expand height |
| `Super + G` / `Super + Alt + G` | Toggle group bar / leave group |
| `Super + Alt + Arrow` | Join window group in direction |
| `Super + Ctrl + Left` / `Right` | Focus previous / next window in group |

### Tags (Workspaces), Scratchpad & Monitors
| Shortcut | Action |
|---|---|
| `Super + 1..9` | Switch to tag 1..9 |
| `Super + 0` | View all tags simultaneously |
| `Super + Shift + 1..9` | Move window to tag 1..9 and follow |
| `Super + Shift + Alt + 1..9` | Move window silently to tag 1..9 |
| `Super + Tab` / `Shift + Tab` | Next / previous tag |
| `Super + BackSpace` | Former tag |
| `Super + Ctrl + Tab` | Draggable workspace overview |
| `Super + [` / `]` | Previous / next occupied tag |
| `Super + M` / `Shift + M` | Minimize / restore window to scratchpad |
| `Super + Z` | Toggle scratchpad |
| `Super + S` | Toggle special workspace (`Tag 0`) |
| `Super + Shift + S` | Move window to/from special workspace |
| `Super + Alt + S` | Send window silently to special workspace |
| `Ctrl + Alt + Tab` / `Shift + Tab` | Focus next / previous monitor |
| `Super + Ctrl + Alt + Left` / `Right` | Move window to monitor |

### Capture, Toggles & Media
| Shortcut | Action |
|---|---|
| `Print` | Screenshot region + annotate (`satty`) |
| `Shift + Print` | Screenshot focused window |
| `Ctrl + Print` | Screenshot active monitor |
| `Alt + Print` | Start / stop screen recording |
| `Super + Print` | Color picker to clipboard (`hyprpicker`) |
| `Super + Ctrl + Print` | OCR text extraction (`tesseract`) |
| `Super + Shift + Space` | Toggle Waybar |
| `Super + Shift + BackSpace` | Toggle window gaps |
| `Super + Ctrl + BackSpace` | Toggle blur, shadows & rounded corners |
| `Super + Ctrl + I` | Toggle idle lock (`swayidle`) |
| `Super + Ctrl + N` | Toggle nightlight (`wlsunset`) |
| `Super + Ctrl + L` | Lock screen (`hyprlock`) |
| `Super + Shift + R` | Reload MangoWM config |
| `Super + ,` / `Shift + ,` | Dismiss notification / dismiss all |
| `Super + Alt + ,` | Invoke notification action |
| `Super + Ctrl + ,` | Toggle Do Not Disturb |
| Volume / Brightness keys | Adjust (hold `Alt` for 1% precision; `Shift + Mute` switches output) |

### Layouts
`Super + L` cycles through `dwindle`, `scroller`, `tile`, `monocle`, and `grid`. Use `Super + Alt + L` to pick any MangoWM layout (`deck`, `center_tile`, `fair`, `vertical_tile`, `vertical_scroller`, etc.).

---

## 24 Included Themes

`afterglow`, `anduril-bluechip`, `catppuccin`, `catppuccin-latte`, `ethereal`, `everforest`, `flexoki-light`, `gruvbox`, `hackerman`, `jade-horse`, `kanagawa`, `last-horizon`, `lumon`, `lupine`, `matte-black`, `miasma`, `nord`, `ristretto`, `rose-pine`, `solitude`, `starship`, `tokyo-night`, `vantablack`, `white`.

Switch live from the menu (`Super + Ctrl + T`) or CLI:

```bash
mangochy theme list
mangochy theme current
mangochy theme set catppuccin
mangochy theme next
```

Every switch updates **MangoWM** (borders, group/tab/overview/jump bars), **Waybar**, **Foot** (live OSC palette broadcast to open terminals!), **Fuzzel**, **Mako**, **Hyprlock**, **SwayOSD**, **btop**, **GTK color-scheme**, and generates/applies a matching 4K minimal geometric wallpaper.

---

## CLI Reference

```bash
mangochy menu [section]
mangochy theme list|current|set <name>|next
mangochy bg next|apply [path]|generate [theme]
mangochy keybindings [--print]
mangochy webapp install|remove
mangochy toggle bar|effects|idle|nightlight|dnd
mangochy capture region|window|output|record|color|ocr
mangochy refresh [--backup|--force]
mangochy doctor
mangochy version
```

---

## Customization

Defaults live under `~/.local/share/mangochy/default/mango/` so updates never clobber your tweaks. Add personal overrides to:

- `~/.config/mango/monitors.conf` — display layout, scale, refresh rate, HDR/VRR
- `~/.config/mango/looknfeel.conf` — gaps, borders, opacity, animations, layouts
- `~/.config/mango/input.conf` — keyboard layouts, repeat rate, trackpad/mouse
- `~/.config/mango/rules.conf` — app window rules & layer rules
- `~/.config/mango/bindings.conf` — custom keybindings (add `# @bind Category | Keys | Description` above a bind to include it in `Super + K`)
- `~/.config/mango/autostart.conf` — extra `exec_once=` entries
- `~/.config/mangochy/themes/<name>/colors.toml` — custom themes (picked up automatically by `mangochy theme list`)
- `~/.config/mangochy/templates/*.tpl` — custom template render targets

Run `mangochy doctor` at any time to validate MangoWM, Foot, Fuzzel, Waybar, Fish, active theme files, and installed packages.

---

## Credits

- **[Omarchy](https://github.com/omacom/omarchy)** by DHH — design inspiration, workflows, and the 24 color palettes (MIT License)
- **[MangoWM](https://github.com/DreamMaoMao/mango)** — ultra-lightweight dwl-based Wayland compositor
- **[CachyOS](https://cachyos.org/)** — performance-tuned Arch Linux distribution
