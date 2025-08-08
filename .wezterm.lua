local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.colors = require("cyberdream")

config.automatically_reload_config = true
config.enable_tab_bar = true
config.window_close_confirmation = "NeverPrompt"
config.window_decorations = "RESIZE"

config.font = wezterm.font("JetBrainsMono Nerd Font", { weight = "Medium", stretch = "Normal", style = "Normal" })
config.font_size = 13

config.default_prog = { "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" }

-- Keybindings
config.keys = {
	{ key = "1", mods = "ALT", action = wezterm.action({ ActivateTab = 0 }) },
	{ key = "2", mods = "ALT", action = wezterm.action({ ActivateTab = 1 }) },
	{ key = "3", mods = "ALT", action = wezterm.action({ ActivateTab = 2 }) },
	{ key = "4", mods = "ALT", action = wezterm.action({ ActivateTab = 3 }) },
	{ key = "5", mods = "ALT", action = wezterm.action({ ActivateTabRelative = 1 }) }, -- cycle forward
	{ key = "%", mods = "ALT|SHIFT", action = wezterm.action.ActivateTabRelative(-1) }, -- cycle backward

	{ key = "W", mods = "CTRL|SHIFT", action = wezterm.action.CloseCurrentPane({ confirm = false }) },

	-- Ctrl+1 sends \x14\x31 (Ctrl+T + '1')
	{ key = "1", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x31" }) },
	{ key = "2", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x32" }) },
	{ key = "3", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x33" }) },
	{ key = "4", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x34" }) },
	{ key = "5", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x35" }) },
	{ key = "6", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x36" }) },
	{ key = "7", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x37" }) },
	{ key = "8", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x38" }) },
	{ key = "9", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x39" }) },
}

return config
