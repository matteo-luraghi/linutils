# Self-Contained Hyprland Setup (Fedora 45+)

Portable, standalone [Hyprland](https://hypr.land/) (`0.57.2+` Lua config) setup with bundled companion configurations (`waybar`, `rofi`, `dunst`, `wlogout`, `alacritty`), scripts, and wallpapers. Cloning this directory to `~/.config/hypr` works immediately without symlinks or external dotfiles frameworks.

---

## Directory Layout

- `hyprland.lua` — Main Hyprland entry point (`require("./lua/...")`)
- `lua/` — Modular config (`monitors.lua`, `environments.lua`, `autostart.lua`, `appearance.lua`, `input.lua`, `workspaces.lua`, `binds.lua`)
- `hyprlock.conf` — Lock screen configuration
- `scripts/` — Wallpaper, Waybar reload, and workspace helper scripts
- `wallpapers/` — Bundled fallback/starter wallpapers
- `waybar/`, `rofi/`, `dunst/`, `wlogout/`, `alacritty/` — Bundled companion configs invoked directly with explicit config paths

---

## Setup on a New Fedora PC

### 1. Enable the Hyprland Copr and Install Packages

Official Fedora repositories do not ship `hyprland`. Enable the active Fedora Copr (`sdegler/hyprland`) and install Hyprland plus all required tools:

```bash
# Enable the active Hyprland Copr repository
sudo dnf copr enable -y sdegler/hyprland

# Install Hyprland and its core ecosystem
sudo dnf install -y \
  hyprland \
  aquamarine \
  hyprlock \
  hyprpaper \
  hyprpicker \
  xdg-desktop-portal-hyprland \
  hyprland-guiutils \
  swww

# Install desktop UI, media, screenshot, clipboard, and hardware control tools
sudo dnf install -y \
  alacritty \
  waybar \
  rofi \
  dunst \
  wlogout \
  cliphist \
  wl-clipboard \
  pamixer \
  brightnessctl \
  ddcutil \
  grim \
  slurp \
  swappy \
  rofimoji \
  pavucontrol \
  blueman \
  mate-polkit \
  jq \
  nautilus \
  gnome-control-center \
  qt6ct

# Install fonts used by Waybar / UI components
sudo dnf install -y \
  fira-code-fonts \
  fontawesome-7-free-fonts \
  fontawesome-7-brands-fonts \
  fontawesome4-fonts
```

#### Optional Tools Used by Specific Binds / Modules

- **Zen Browser (Flatpak)** (`SUPER + B` and `workspaces.sh`):
  ```bash
  flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  flatpak install -y flathub app.zen_browser.zen
  ```
- **Tailscale** (used by `waybar/tailscale.sh` status module):
  Follow [Tailscale's Fedora instructions](https://tailscale.com/download/linux/fedora) or `sudo dnf install tailscale` once the Tailscale repo is enabled.
- **Additional Fonts (Recommended for identical typography)**:
  - `Roboto Mono for Powerline` (used by `alacritty/alacritty.toml`; install into `~/.local/share/fonts/` from [powerline/fonts](https://github.com/powerline/fonts))
  - `Fira Sans` (used by `waybar/style.css`, `rofi/config.rasi`, `dunst/dunstrc`, `wlogout/style.css`, `hyprlock.conf`; if absent, Waybar/GTK fall back to Roboto/sans-serif)

### 2. Clone This Configuration

Back up any existing `~/.config/hypr` directory and clone directly into `~/.config/hypr`:

```bash
mv ~/.config/hypr ~/.config/hypr.bak 2>/dev/null || true
git clone <YOUR_REPO_URL> ~/.config/hypr
chmod +x ~/.config/hypr/scripts/*.sh ~/.config/hypr/waybar/tailscale.sh
```

> **Note:** If you already keep wallpapers in `~/Pictures/wallpapers/`, `scripts/default_wallpaper.sh` and `scripts/random_wallpaper.sh` will automatically prefer `~/Pictures/wallpapers/` and fall back to `~/.config/hypr/wallpapers/` if empty.

### 3. Log Into Hyprland

- **From GDM (GNOME login screen):** Click your username, click the bottom-right gear icon, select **Hyprland**, and log in.
- **From a TTY:** Run `start-hyprland` (the compositor binary itself is `Hyprland`, capital `H`).

---

## Machine-Specific Notes

- **Monitors & Workspaces (`lua/workspaces.lua`)**: Workspaces `1–5` prefer `HDMI-A-1` and `6–10` prefer `eDP-1`. Adjust output names (`hyprctl monitors`) if your new machine uses different display connectors.
- **Keyboard Layout (`lua/input.lua`)**: Configured as `kb_layout = "it"` with touchpad `natural_scroll = true`.
- **Custom Scripts (`scripts/`)**:
  - `scripts/workspaces.sh` (`SUPER + Shift + Return`) launches `alacritty ... -e ./code.sh` (expects `~/code.sh`).

---

## Keybindings Quick Reference (`SUPER` = Windows Key)

| Shortcut | Action |
|---|---|
| `SUPER + Return` | Open Alacritty |
| `SUPER + Space` | Application launcher (`rofi`) |
| `SUPER + Q` | Close active window |
| `SUPER + T` | Toggle floating |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + E` | Open Nautilus file manager |
| `SUPER + B` | Open Zen Browser |
| `SUPER + V` | Clipboard history (`cliphist` + `rofi`) |
| `SUPER + .` | Emoji picker (`rofimoji`) |
| `SUPER + S` | Open GNOME Settings |
| `SUPER + Shift + S` | Area screenshot (`grim` + `slurp` + `swappy`) |
| `SUPER + Shift + L` | Lock screen (`hyprlock`) |
| `SUPER + Shift + B` | Reload Waybar |
| `SUPER + W` / `SUPER + Shift + W` | Random / default wallpaper (`swww`) |
| `SUPER + H/J/K/L` | Focus left / down / up / right |
| `SUPER + 1..0` | Switch to workspace `1..10` |
| `SUPER + Shift + 1..0` | Move window to workspace `1..10` |
| `SUPER + U / I` | External monitor brightness down / up (`ddcutil`) |
| `SUPER + Shift + U / I` | Laptop backlight brightness down / up (`brightnessctl`) |
