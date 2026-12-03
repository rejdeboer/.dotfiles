local defaults = require("config.defaults")
local dsp = hl.dsp
local main = "SUPER + "

local function bind(keys, description, dispatcher, options)
    options = options or {}
    options.description = description
    hl.bind(keys, dispatcher, options)
end

local function exec(keys, description, command, options)
    bind(keys, description, dsp.exec_cmd(command), options)
end

exec(main .. "Return", "Open terminal", defaults.terminal)
if defaults.filemanager then
    exec(main .. "E", "Open file manager", defaults.filemanager)
end
bind(main .. "Q", "Close current window", dsp.window.close())
bind(main .. "SHIFT + M", "Exit Hyprland", dsp.exit())
bind(main .. "V", "Toggle floating", dsp.window.float({ action = "toggle" }))
exec(main .. "space", "Open application launcher", defaults.applauncher)
bind(main .. "F", "Toggle fullscreen", dsp.window.fullscreen())
bind(main .. "Y", "Toggle pin on current window", dsp.window.pin())

exec("Print", "Copy screenshot of a region", defaults.shot_region)
exec("CTRL + Print", "Copy screenshot of the active window", defaults.shot_window)
exec("ALT + Print", "Copy screenshot of the active display", defaults.shot_screen)

bind(main .. "K", "Toggle window group", dsp.group.toggle())
bind(main .. "Tab", "Switch to next window in group", dsp.group.next())

bind(main .. "SHIFT + G", "Restore CachyOS gaps", function()
    hl.config({ general = { gaps_out = 5, gaps_in = 3 } })
end)
bind(main .. "G", "Remove gaps between windows", function()
    hl.config({ general = { gaps_out = 0, gaps_in = 0 } })
end)

local function volume(key, description, command)
    local fifo = defaults.wob_fifo
    local read_volume = [[wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{ print /MUTED/ ? 0 : int($2 * 100 + 0.5) }']]
    exec(key, description, command .. " && if test -p " .. fifo .. "; then " .. read_volume
        .. " | timeout 1 sh -c 'cat > \"$1\"' sh " .. fifo .. "; fi", { locked = true, repeating = true })
end

volume("XF86AudioRaiseVolume", "Raise volume", "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+")
volume("XF86AudioLowerVolume", "Lower volume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")
volume("XF86AudioMute", "Toggle audio mute", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
exec("XF86AudioPlay", "Toggle playback", "playerctl play-pause")
exec("XF86AudioNext", "Next track", "playerctl next")
exec("XF86AudioPrev", "Previous track", "playerctl previous")
exec("XF86MonBrightnessUp", "Increase brightness", "brightnessctl s +5%", { locked = true, repeating = true })
exec("XF86MonBrightnessDown", "Decrease brightness", "brightnessctl s 5%-", { locked = true, repeating = true })
exec(main .. "L", "Lock the screen", defaults.lock)
exec(main .. "O", "Reload Waybar", "killall -SIGUSR2 waybar")

for _, direction in ipairs({ "left", "right", "up", "down" }) do
    bind(main .. direction, "Focus " .. direction, dsp.focus({ direction = direction }))
    bind(main .. "SHIFT + " .. direction, "Move window " .. direction, dsp.window.move({ direction = direction }))
end
bind(main .. "mouse:272", "Drag window", dsp.window.drag(), { mouse = true })
bind(main .. "mouse:273", "Resize window with mouse", dsp.window.resize(), { mouse = true })

local resize_directions = {
    { "right", "l", 15, 0 },
    { "left", "h", -15, 0 },
    { "up", "k", 0, -15 },
    { "down", "j", 0, 15 },
}
local function resize_binds(prefix)
    for _, direction in ipairs(resize_directions) do
        local arrow, letter, x, y = table.unpack(direction)
        for _, key in ipairs({ arrow, letter }) do
            bind(prefix .. key, "Resize " .. arrow, dsp.window.resize({ x = x, y = y, relative = true }))
        end
    end
end

bind(main .. "R", "Enter resize mode", dsp.submap("resize"))
hl.define_submap("resize", function()
    resize_binds("")
    bind("Escape", "Exit resize mode", dsp.submap("reset"))
end)
resize_binds(main .. "CTRL + SHIFT + ")

for workspace = 1, 10 do
    local key = workspace % 10
    bind(main .. key, "Switch to workspace " .. workspace, dsp.focus({ workspace = workspace }))
    bind(main .. "CTRL + " .. key, "Move window and switch to workspace " .. workspace,
        dsp.window.move({ workspace = workspace }))
    bind(main .. "SHIFT + " .. key, "Move window silently to workspace " .. workspace,
        dsp.window.move({ workspace = workspace, follow = false }))
end

bind(main .. "CTRL + left", "Move window to workspace −1", dsp.window.move({ workspace = "-1" }))
bind(main .. "CTRL + right", "Move window to workspace +1", dsp.window.move({ workspace = "+1" }))
bind(main .. "period", "Next existing workspace", dsp.focus({ workspace = "e+1" }))
bind(main .. "comma", "Previous existing workspace", dsp.focus({ workspace = "e-1" }))
bind(main .. "mouse_down", "Next existing workspace", dsp.focus({ workspace = "e+1" }))
bind(main .. "mouse_up", "Previous existing workspace", dsp.focus({ workspace = "e-1" }))
bind(main .. "slash", "Return to previous workspace", dsp.focus({ workspace = "previous" }))

bind(main .. "minus", "Move window to special workspace", dsp.window.move({ workspace = "special" }))
bind(main .. "equal", "Toggle special workspace", dsp.workspace.toggle_special())
bind(main .. "F1", "Toggle scratchpad", dsp.workspace.toggle_special("scratchpad"))
bind(main .. "ALT + SHIFT + F1", "Move window silently to scratchpad",
    dsp.window.move({ workspace = "special:scratchpad", follow = false }))
