-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("gnome-keyring-daemon --start --components=secrets,ssh,pkcs11")
	hl.exec_cmd("dbus-update-activation-environment --all")
	hl.exec_cmd("noctalia")
	-- hl.exec_cmd("sleep 5 && openrgb --startminimized --profile 'off'")
	-- hl.exec_cmd("bitwarden-desktop")
	-- hl.exec_cmd("rbw-agent")
	-- hl.exec_cmd("xhost +SI:localuser:root")
end)
