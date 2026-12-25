local terminal = "ghostty"

return {
	---------------------
	---- MY PROGRAMS ----
	---------------------

	terminal = terminal,
	fileManager = "dolphin",
	menu = "noctalia msg panel-toggle launcher",
	clipboard = "noctalia msg panel-toggle clipboard",
	code = terminal .. " -e nvim",
	browser = "firefox",
	power_menu = "noctalia msg panel-toggle session",
}
