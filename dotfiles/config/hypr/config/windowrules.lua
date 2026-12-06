-- In your windowrules.lua / hyprland.lua
hl.layer_rule({
    name = "hyprlauncher-blur",
    match = { namespace = "^hyprlauncher$" },
    blur = true,
    ignore_alpha = 0.2,
})

