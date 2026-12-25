---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "de",
		kb_variant = "nodeadkeys",
		kb_model = "",
		kb_options = "caps:escape",
		kb_rules = "",
		repeat_rate = 50,
		repeat_delay = 300,

		numlock_by_default = true,

		follow_mouse = 1,

		sensitivity = -0.2, -- matches KDE PointerAcceleration=-0.200 (libinput speed)
		accel_profile = "flat",

		touchpad = {
			natural_scroll = false,
		},
	},
	cursor = {
		no_warps = true,
		no_break_fs_vrr = true,
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})
