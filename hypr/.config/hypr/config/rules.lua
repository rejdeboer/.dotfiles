local colors = require("config.colors")

-- Float utility windows and dialogs.
for _, class in ipairs({
    "^(org.pulseaudio.pavucontrol)",
    "^(blueman-manager)$",
    "^(xdg-desktop-portal-gtk|xdg-desktop-portal-kde|xdg-desktop-portal-hyprland)(.*)$",
    "^(polkit-gnome-authentication-agent-1|hyprpolkitagent|org.org.kde.polkit-kde-authentication-agent-1)(.*)$",
    "^(CachyOSHello)$",
    "^(zenity)$",
    "^(game-server)$",
    "^(game-client)$",
}) do
    hl.window_rule({ match = { class = class }, float = true })
end

for _, title in ipairs({ "Picture in picture", "Save File", "Open File", "Steam - Self Updater" }) do
    hl.window_rule({ match = { class = "^$", title = "^(" .. title .. ")$" }, float = true })
end
hl.window_rule({ match = { class = "^(LibreWolf)$", title = "^(Picture-in-Picture)$" }, float = true })

hl.window_rule({ match = { class = "^(thunar|nemo)$" }, opacity = 0.92 })
hl.window_rule({ match = { class = "^(discord|armcord|webcord)$" }, opacity = 0.96 })
hl.window_rule({ match = { title = "^(QQ|Telegram)$" }, opacity = 0.95 })
hl.window_rule({ match = { title = "^(NetEase Cloud Music Gtk4)$" }, opacity = 0.95 })

hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, float = true, size = "960 540" })
hl.window_rule({ match = { title = "^(imv|mpv|danmufloat|termfloat|nemo|ncmpcpp)$" }, float = true, size = "960 540" })
hl.window_rule({ match = { title = "^(danmufloat)$" }, pin = true })
hl.window_rule({ match = { title = "^(danmufloat|termfloat)$" }, rounding = 5 })
hl.window_rule({ match = { class = "^(kitty|Alacritty)$" }, animation = "slide right" })
hl.window_rule({ match = { class = "^(org.mozilla.firefox)$" }, no_blur = true })

hl.window_rule({
    match = { float = true, workspace = "w[fv1-10]" },
    border_size = 2,
    border_color = colors.cachylblue,
    rounding = 8,
})
hl.window_rule({ match = { float = false, workspace = "f[1-10]" }, border_size = 3, rounding = 4 })

hl.workspace_rule({ workspace = "w[tv1-10]", gaps_out = 5, gaps_in = 3 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 5, gaps_in = 3 })

hl.layer_rule({ match = { namespace = "logout_dialog" }, animation = "slide top" })
hl.layer_rule({ match = { namespace = "waybar" }, animation = "slide down" })
hl.layer_rule({ match = { namespace = "wallpaper" }, animation = "fade 50%" })

-- Start Steam games fullscreen and ignore subsequent client fullscreen/maximize requests.
hl.window_rule({ match = { class = [[^steam_app_\d+$]] }, fullscreen = true, suppress_event = "maximize fullscreen" })
