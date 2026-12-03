local colors = require("config.colors")

hl.monitor({ output = "DP-1", mode = "2560x1440@180", position = "0x0", scale = 1 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_SIZE", "24")
hl.env("QT_CURSOR_SIZE", "24")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 5,
        border_size = 3,
        col = { active_border = colors.tokyogray, inactive_border = colors.tokyodarkgray },
        layout = "dwindle",
        snap = { enabled = true },
    },
    decoration = {
        rounding = 10,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = { enabled = true, range = 4, render_power = 3, color = "rgba(1a1a1aee)" },
        blur = {
            enabled = true,
            size = 5,
            passes = 3,
            popups = true,
            new_optimizations = true,
            vibrancy = 0.1696,
        },
    },
    input = {
        follow_mouse = 2,
        float_switch_override_focus = 2,
        kb_options = "ctrl:nocaps",
    },
    binds = {
        allow_workspace_cycles = true,
        workspace_back_and_forth = 1,
        workspace_center_on = 1,
        movefocus_cycles_fullscreen = true,
        window_direction_monitor_fallback = true,
    },
    group = {
        col = { border_active = colors.tokyogray, border_inactive = colors.tokyodarkgray },
        groupbar = {
            font_family = "Fira Sans",
            text_color = colors.cachydblue,
            col = { active = colors.tokyogray, inactive = colors.tokyodarkgray },
        },
    },
    misc = {
        font_family = "Fira Sans",
        splash_font_family = "Fira Sans",
        disable_hyprland_logo = true,
        col = { splash = colors.cachylgreen },
        background_color = colors.cachydblue,
        enable_swallow = true,
        swallow_regex = "^(nautilus|nemo|thunar|btrfs-assistant.)$",
        focus_on_activate = true,
        vrr = 2,
    },
    render = { direct_scanout = 1 },
    master = { new_status = "master", special_scale_factor = 0.8 },
    xwayland = { force_zero_scaling = true },
})

hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "down", action = "close" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "left", action = "float" })
