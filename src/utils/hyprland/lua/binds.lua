-- Keybindings
local home = os.getenv("HOME")
local hyprDir = home .. "/.config/hypr"
local mainMod = "SUPER"

-- Applications & core actions
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(string.format("alacritty --config-file %s/alacritty/alacritty.toml", hyprDir)))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("nautilus --new-window"))
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd(string.format("rofi -config %s/rofi/config.rasi -show drun", hyprDir)))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("flatpak run app.zen_browser.zen"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(hyprDir .. "/scripts/reload-waybar.sh"))

-- Prepare workspaces for coding
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd(hyprDir .. "/scripts/workspaces.sh"))

-- Volume control
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pamixer -t"), { locked = true })

-- Brightness control
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"))
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd("ddcutil setvcp 10 - 5"))
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("ddcutil setvcp 10 + 5"))
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.exec_cmd("brightnessctl set 5%-"))
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.exec_cmd("brightnessctl set 5%+"))

-- Screenshots
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd('grim -g "$(slurp)" - | swappy -f -'))

-- Clipboard picker
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(string.format("cliphist list | rofi -config %s/rofi/config.rasi -dmenu | cliphist decode | wl-copy", hyprDir)))

-- GNOME settings
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("XDG_CURRENT_DESKTOP=GNOME gnome-control-center"))

-- Emoji picker
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd(string.format('rofimoji --selector rofi --selector-args="-config %s/rofi/config.rasi" --action type', hyprDir)))

-- Move focus with mainMod + vim motions
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Wallpapers
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(hyprDir .. "/scripts/random_wallpaper.sh"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(hyprDir .. "/scripts/default_wallpaper.sh"))
