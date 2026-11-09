hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = 1 })

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
    general = {
        gaps_in = 1,
        gaps_out = 4,
        resize_on_border = true,
    },
    decoration = {
        rounding = 3,
        active_opacity = 0.9,
        inactive_opacity = 0.7,
        blur = { enabled = false },
        shadow = { enabled = false },
    },
    dwindle = { preserve_split = true },
    misc = { disable_hyprland_logo = true },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "down", mods = "SUPER", action = "close" })
hl.gesture({ fingers = 3, direction = "up", mods = "SUPER", scale = 1.5, action = "fullscreen" })
