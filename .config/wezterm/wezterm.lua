-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- start wezterm in maximized window
local mux = wezterm.mux

wezterm.on("gui-startup", function()
	local tab, pane, window = mux.spawn_window({})
	window:gui_window():maximize()
end)

-- This is where you actually apply your config choices
config.font = wezterm.font("Iosevka NF")
config.font_size = 16.0
config.enable_csi_u_key_encoding = true
config.window_background_opacity = 0.8
config.macos_window_background_blur = 10
config.window_decorations = "RESIZE"
config.colors = {
	ansi = {
		"#1f1f1f",
		"#f44747",
		"#608b4e",
		"#dcdcaa",
		"#569cd6",
		"#c678dd",
		"#56b6c2",
		"#d4d4d4",
	},
	background = "#1f1f1f",
	brights = {
		"#808080",
		"#f44747",
		"#608b4e",
		"#dcdcaa",
		"#569cd6",
		"#c678dd",
		"#56b6c2",
		"#d4d4d4",
	},
	cursor_bg = "#d4d4d4",
	cursor_border = "#d4d4d4",
	cursor_fg = "#1f1f1f",
	foreground = "#d4d4d4",
	selection_bg = "#dcdcaa",
	selection_fg = "#1f1f1f",
}

config.leader = { key = "`", timeout_milliseconds = 5000 }
local act = wezterm.action

config.keys = {
	{
		mods = "CMD",
		key = "t",
		action = act.SpawnTab("CurrentPaneDomain"),
	},
	{
		mods = "CMD|SHIFT",
		key = "c",
		action = act.CloseCurrentTab({ confirm = true }),
	},
	{
		mods = "CMD|SHIFT",
		key = "h",
		action = wezterm.action.ActivatePaneDirection("Left"),
	},
	{
		mods = "CMD|SHIFT",
		key = "j",
		action = wezterm.action.ActivatePaneDirection("Down"),
	},
	{
		mods = "CMD|SHIFT",
		key = "k",
		action = wezterm.action.ActivatePaneDirection("Up"),
	},
	{
		mods = "CMD|SHIFT",
		key = "l",
		action = wezterm.action.ActivatePaneDirection("Right"),
	},
	{
		mods = "CMD",
		key = "Enter",
		action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	{
		mods = "CMD|SHIFT",
		key = "Enter",
		action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
	},
	{
		mods = "LEADER",
		key = "%",
		action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	{
		mods = "LEADER",
		key = '"',
		action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "z",
		mods = "LEADER",
		action = act.TogglePaneZoomState,
	},
	{
		key = "x",
		mods = "LEADER",
		action = act.CloseCurrentPane({ confirm = true }),
	},
	{
		key = "k",
		mods = "LEADER",
		action = act.CloseCurrentTab({ confirm = true }),
	},
	{
		key = "[",
		mods = "LEADER",
		action = act.ActivateCopyMode,
	},
	{
		key = "2",
		mods = "LEADER",
		action = act.SpawnWindow,
	},
	{
		mods = "LEADER",
		key = "c",
		action = act.SpawnTab("CurrentPaneDomain"),
	},
	{
		mods = "LEADER",
		key = "p",
		action = wezterm.action.ActivateTabRelative(-1),
	},
	{
		mods = "CMD",
		key = "p",
		action = wezterm.action.ActivateTabRelative(-1),
	},
	{
		mods = "LEADER",
		key = "n",
		action = wezterm.action.ActivateTabRelative(1),
	},
	{
		mods = "CMD",
		key = "n",
		action = wezterm.action.ActivateTabRelative(1),
	},
	{
		mods = "LEADER",
		key = "h",
		action = wezterm.action.ActivatePaneDirection("Left"),
	},
	{
		mods = "LEADER",
		key = "j",
		action = wezterm.action.ActivatePaneDirection("Down"),
	},
	{
		mods = "LEADER",
		key = "k",
		action = wezterm.action.ActivatePaneDirection("Up"),
	},
	{
		mods = "CMD",
		key = "w",
		action = act.CloseCurrentPane({ confirm = true }),
	},
}

for i = 1, 9 do
	table.insert(config.keys, {
		mods = "CMD",
		key = tostring(i),
		action = act.ActivateTab(i - 1),
	})

	table.insert(config.keys, {
		mods = "ALT|SHIFT",
		key = "phys:" .. tostring(i),
		action = act.MoveTab(i - 1),
	})
end
-- and finally, return the configuration to wezterm
return config
