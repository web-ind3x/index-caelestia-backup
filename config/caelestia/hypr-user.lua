hl.config({
    decoration = {
        active_opacity = 0.9,
        inactive_opacity = 0.8,
        blur = {
            enabled = true,
            size = 1,
            passes = 2,
            ignore_opacity = true,
            noise = 0.0117,
            contrast = 0.8916,
            brightness = 0.8172,
            vibrancy = 0.1696,
        },
    },
})
hl.layer_rule({
    match = { namespace = "caelestia-drawers" },
    blur = false,
})
hl.window_rule({
    match = { class = "^foot$" },
    opacity = "0.9 0.85 override",
})
hl.layer_rule({
    match = { namespace = "caelestia-notchpill" },
    blur = true,
    ignore_alpha = 0.2,
})
local home = os.getenv("HOME")
hl.bind("SUPER + ALT + W", hl.dsp.exec_cmd(home .. "/.local/bin/wallhaven-fetch random"))

hl.bind("SUPER + ALT + G", hl.dsp.exec_cmd("qs -c caelestia ipc call wallhaven toggle"))
