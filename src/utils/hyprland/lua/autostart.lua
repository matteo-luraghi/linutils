-- Autostart applications and services
local home = os.getenv("HOME")
local hyprDir = home .. "/.config/hypr"

hl.on("hyprland.start", function()
    hl.exec_cmd(string.format("waybar -c %s/waybar/config -s %s/waybar/style.css", hyprDir, hyprDir))
    hl.exec_cmd(string.format("dunst -conf %s/dunst/dunstrc", hyprDir))
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("swww-daemon")
    hl.exec_cmd(hyprDir .. "/scripts/default_wallpaper.sh")

    hl.exec_cmd("systemctl --user start pipewire pipewire-pulse wireplumber")

    -- Clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Polkit authentication agent
    hl.exec_cmd("/usr/libexec/polkit-mate-authentication-agent-1")
end)
