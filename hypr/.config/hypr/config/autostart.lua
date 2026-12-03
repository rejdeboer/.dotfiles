local defaults = require("config.defaults")

hl.on("hyprland.start", function()
    hl.exec_cmd('swaybg -i "$HOME/Pictures/wallpapers/japan-dark.jpg" -m fill')
    hl.exec_cmd("waybar")
    hl.exec_cmd("command -v fcitx5 >/dev/null 2>&1 && fcitx5 -d")
    hl.exec_cmd("mako")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("command -v swayidle >/dev/null 2>&1 && " .. defaults.idlehandler)

    local fifo = defaults.wob_fifo
    -- Keep the FIFO open for both reading and writing so WOB survives between key presses.
    hl.exec_cmd("command -v wob >/dev/null 2>&1 && (test -p " .. fifo .. " || mkfifo -m 600 " .. fifo
        .. ") && exec wob 0<>" .. fifo)
end)
