TERMINAL        = "kitty"
FILE_MANAGER    = "nautilus"
BROWSER         = "firefox"
LAUNCHER        = 'rofi -show drun -show-icons -modi "drun,clip:rofi-cliphist"'
MONITOR1        = ""
MONITOR2        = ""
MONITOR3        = ""
PRIMARY_MONITOR = MONITOR1
NUM_WPM         = 5

for i = 1, NUM_WPM do
    hl.workspace_rule({ workspace = tostring(i), monitor = MONITOR1, default = true, persistent = true })
end

hl.monitor({
    output   = MONITOR1,
    mode     = "1920x1080@60",
    position = "auto",
    scale    = 0.83,
})

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("xwayland-satellite")
    hl.exec_cmd("xhost +SI:localuser:root")
end)

hl.config({
    general = {
        gaps_in = 8,
        gaps_out = 14,
        border_size = 2,
        extend_border_grab_area = 10,
        resize_on_border = true,
        col = {
            active_border = "rgba(255,  255, 255, 0.67)",
            inactive_border = "#1f1f1f",
        },
    },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
    decoration = {
        shadow = {
            enabled = false,
        },
        dim_special = 0.3,
        rounding = 0,
        active_opacity = 1,
        inactive_opacity = 0.67,
        fullscreen_opacity = 1,
        blur = {
            enabled = false,
        },
    },
})

hl.config({
    dwindle = {
        preserve_split = true,
    },
    ecosystem = {
        no_update_news = true,
        no_donation_nag = true,
    },
    misc = {
        middle_click_paste = false,
        enable_swallow = true,
        swallow_regex = "(kitty|ghostty|[Kk]onsole|Alacritty|gnome-terminal|xfce[0-9]?-terminal)",
        vrr = 3,
        session_lock_xray = true,
    },
    input = {
        touchpad = {
            natural_scroll = true,
        },
        sensitivity = -0.06,
        accel_profile = "flat",
    },
    render = {
        direct_scanout = 1,
    },
    xwayland = {
        force_zero_scaling = true
    },

    ["misc.focus_on_activate"] = true,
})
