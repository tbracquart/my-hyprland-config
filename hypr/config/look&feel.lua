-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,
	

        border_size = 2,

        col = {
            active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = true,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 15,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 0.9,
        inactive_opacity = 0.85,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 2,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

-- Vitesses multipliées par 2 (Basées sur les valeurs en commentaire)
hl.animation({ leaf = "global",        enabled = true,  speed = 20,       bezier = "default" })         -- 10
hl.animation({ leaf = "border",        enabled = true,  speed = 10.78,    bezier = "easeOutQuint" })    -- 5.39
hl.animation({ leaf = "windows",       enabled = true,  speed = 9.58,     spring = "easy" })            -- 4.79
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 8.2,      spring = "easy",         style = "popin 87%" }) -- 4.1
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 2.98,     bezier = "linear",       style = "popin 87%" }) -- 1.49
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 3.46,     bezier = "almostLinear" })    -- 1.73
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 2.92,     bezier = "almostLinear" })    -- 1.46
hl.animation({ leaf = "fade",          enabled = true,  speed = 6.06,     bezier = "quick" })           -- 3.03
hl.animation({ leaf = "layers",        enabled = true,  speed = 7.62,     bezier = "easeOutQuint" })    -- 3.81
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 8,        bezier = "easeOutQuint", style = "fade" })    -- 4
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 3,        bezier = "linear",       style = "fade" })    -- 1.5
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 3.58,     bezier = "almostLinear" })    -- 1.79
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 2.78,     bezier = "almostLinear" })    -- 1.39
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 3.88,     bezier = "almostLinear", style = "fade" })    -- 1.94
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 2.42,     bezier = "almostLinear", style = "fade" })    -- 1.21
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 3.88,     bezier = "almostLinear", style = "fade" })    -- 1.94
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 14,       bezier = "quick" })           -- 7

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
hl.window_rule({
   name  = "no-gaps-wtv1",
   match = { float = false, workspace = "w[tv1]" },
   border_size = 0,
   rounding    = 0,
})
hl.window_rule({
    name  = "no-gaps-f1",
    match = { float = false, workspace = "f[1]" },
    border_size = 0,
    rounding    = 0,
})

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

