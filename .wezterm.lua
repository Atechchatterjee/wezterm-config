-- Pull in the wezterm API
local wezterm = require("wezterm")
local mux = wezterm.mux
local act = wezterm.action

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices
--
-- config.color_scheme = "Harper (Gogh)"
config.color_scheme = "Hardcore"
-- config.color_scheme = "tokyonight"
-- config.color_scheme = "tokyonight"
-- config.color_scheme = "Molokai (Gogh)"
-- config.color_scheme = "Monokai Remastered"
-- config.color_scheme = "Arthur"
-- config.color_scheme = "Mellifluous"
-- config.color_scheme = "Solarized Dark - Patched"
-- config.front_end = "WebGpu"

config.warn_about_missing_glyphs = false
config.keys = {
	{
		key = "n",
		mods = "SHIFT|CTRL",
		action = wezterm.action.ToggleFullScreen,
	},
}

config.notification_handling = "NeverShow"

-- my coolnight colorscheme
-- config.colors = {
-- 	foreground = "#CBE0F0",
-- 	background = "#011423",
-- 	cursor_bg = "#47FF9C",
-- 	cursor_border = "#47FF9C",
-- 	cursor_fg = "#011423",
-- 	selection_bg = "#033259",
-- 	selection_fg = "#CBE0F0",
-- 	ansi = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#0FC5ED", "#a277ff", "#24EAF7", "#24EAF7" },
-- 	brights = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#A277FF", "#a277ff", "#24EAF7", "#24EAF7" },
-- }

-- config.colors = {
-- 	background = "#000000",
-- }

-- config.font = wezterm.font("RecMonoCasual Nerd Font")
-- config.font = wezterm.font("JetBrains Mono")

config.font_size = 13
config.line_height = 1.2
-- config.freetype_load_flags = "NO_HINTING"
config.font = wezterm.font({
	family = "Iosevka Nerd Font",
	weight = "Regular",
	harfbuzz_features = { "calt=0", "clig=0", "liga=0" },
})
config.freetype_load_target = "Light"

config.enable_tab_bar = true
config.tab_bar_at_bottom = true
config.use_fancy_tab_bar = false
config.cell_width = 1

-- config.window_decorations = "RESIZE"
config.window_background_opacity = 1

config.window_padding = {
	left = "1cell",
	right = "1cell",
	top = "0.5cell",
	bottom = "0cell",
}
config.keys = {
	-- Disable WezTerm's default assignment for Ctrl+Shift+F if one exists
	{
		key = "F",
		mods = "CTRL|SHIFT",
		action = act.DisableDefaultAssignment,
	},
	-- Explicitly send the key combination to the pane
	{
		key = "F",
		mods = "CTRL|SHIFT",
		action = act.SendKey({ key = "F", mods = "CTRL|SHIFT" }),
	},
}

wezterm.on("gui-startup", function(cmd)
	local tab, pane, window = mux.spawn_window(cmd or {})
	window:gui_window():toggle_fullscreen()
end)

-- and finally, return the configuration to wezterm
return config
