local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.max_fps = 120

config.window_padding = {
	left = 5,
	right = 0,
	top = 0,
	bottom = 0,
}
config.background = {
	{
		source = {
			File = "C:\\Users\\Can\\stars-galaxy.jpg",
		},
		attachment = { Parallax = 0.1 },
	},
}

config.hide_tab_bar_if_only_one_tab = true
config.window_background_opacity = 0.1
config.win32_system_backdrop = "Acrylic"

config.colors = require("cyberdream")

config.automatically_reload_config = true
config.enable_tab_bar = true
config.window_close_confirmation = "NeverPrompt"
config.window_decorations = "RESIZE"

config.font = wezterm.font("JetBrainsMono Nerd Font", { weight = "Medium", stretch = "Normal", style = "Normal" })
config.font_size = 14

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
	-- { key = "7", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x37" }) }, -- CTRL + 7 opens up snack.terminal
	-- { key = "8", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x38" }) },
	-- { key = "9", mods = "CTRL", action = wezterm.action({ SendString = "\x14\x39" }) },

	-- Fix for SHIFT + ENTER not being recognized in nvim
	{ key = "Enter", mods = "SHIFT", action = wezterm.action.SendString("\x1b[13;2u") },
}

return config
