return {
    terminal = "alacritty",
    -- Set a file manager here to enable Super+E.
    filemanager = nil,
    applauncher = "wofi",
    idlehandler = "swayidle -w timeout 300 'swaylock -f -c 000000' before-sleep 'swaylock -f -c 000000'",
    lock = "swaylock-fancy -e -K -p 10 -f Hack-Regular",
    shot_region = "hyprshot --clipboard-only -m region",
    shot_window = "hyprshot --clipboard-only -m window -m active",
    shot_screen = "hyprshot --clipboard-only -m output -m active",
    wob_fifo = '"$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/wob.fifo"',
}
