-- wezterm.lua
-- WezTerm configuration. Cross-platform (Windows / macOS / Linux).
-- Inspired by a YouTube setup, adapted for this machine (Windows + PowerShell).

local wezterm = require("wezterm")

-- config_builder() gives nicer error messages if something in here is wrong.
local config = wezterm.config_builder()

-- ───────────────────────────── platform detection ─────────────────────────────
-- These let us apply different settings per operating system from one file,
-- so the same config can be cloned and used on any device.
local is_windows = os.getenv("OS") and os.getenv("OS"):lower():find("windows") ~= nil
local is_macos = wezterm.target_triple:lower():find("darwin") ~= nil

-- ───────────────────────────────── appearance ─────────────────────────────────
config.color_scheme = "rose-pine-moon" -- the purple/blue theme from the video
config.max_fps = 120 -- smoother rendering/scrolling on high-refresh displays
config.font = wezterm.font("Hack Nerd Font", { weight = "Regular" })
config.font_size = 12.0

-- Tab bar
config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = true -- no tab bar clutter when there's one tab
config.use_fancy_tab_bar = true

-- Window chrome: keep the resize border but drop the title bar (clean look).
config.window_decorations = "RESIZE"
config.window_frame = {
	font = wezterm.font("Hack Nerd Font", { weight = "Bold" }),
}

-- A little breathing room inside the window.
config.window_padding = { left = 8, right = 8, top = 8, bottom = 8 }

-- When you split into multiple panes, dim the ones you're not focused on
-- so the active pane stands out. (saturation/brightness are multipliers, 0..1)
config.inactive_pane_hsb = {
	saturation = 0.8,
	brightness = 0.6,
}

-- ─────────────────────────── per-platform tweaks ─────────────────────────────
if is_windows then
	-- Acrylic = the translucent, frosted-glass background effect on Windows 11.
	config.win32_system_backdrop = "Acrylic"
	config.window_background_opacity = 0.85 -- 1.0 = fully opaque, lower = more see-through
	config.window_frame.font_size = 10.0
end

if is_macos then
	config.window_background_opacity = 0.8
	config.macos_window_background_blur = 50
	config.font_size = 15.0
	config.window_frame.font_size = 13.0
end

-- ─────────────────────────────────── shell ───────────────────────────────────
-- On Windows we default to PowerShell. (No default_domain/WSL override.)
-- You can still open WSL or cmd from the launcher menu: LEADER then l.
if is_windows then
	config.default_prog = { "powershell.exe", "-NoLogo" }
end

-- ──────────────────────────────────── keys ───────────────────────────────────
-- The "leader" is a prefix key you press first, then a second key — like tmux.
-- Here: Ctrl+Space, then the action key. Default bindings are kept enabled,
-- so normal copy/paste etc. still work; these are extras on top.
config.leader = { key = "Space", mods = "CTRL", timeout_milliseconds = 1500 }

config.keys = {
	-- Tabs
	{ key = "c", mods = "LEADER", action = wezterm.action.SpawnTab("CurrentPaneDomain") },
	{ key = "x", mods = "LEADER", action = wezterm.action.CloseCurrentTab({ confirm = true }) },
	{ key = "n", mods = "LEADER", action = wezterm.action.ActivateTabRelative(1) },
	{ key = "p", mods = "LEADER", action = wezterm.action.ActivateTabRelative(-1) },

	-- Panes (splits)
	{ key = "\\", mods = "LEADER", action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
	{ key = "-", mods = "LEADER", action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }) },
	{ key = "w", mods = "LEADER", action = wezterm.action.CloseCurrentPane({ confirm = true }) },
	{ key = "z", mods = "LEADER", action = wezterm.action.TogglePaneZoomState }, -- fullscreen one pane

	-- Move focus between panes with leader + h/j/k/l (vim-style)
	{ key = "h", mods = "LEADER", action = wezterm.action.ActivatePaneDirection("Left") },
	{ key = "j", mods = "LEADER", action = wezterm.action.ActivatePaneDirection("Down") },
	{ key = "k", mods = "LEADER", action = wezterm.action.ActivatePaneDirection("Up") },
	{ key = "l", mods = "LEADER", action = wezterm.action.ActivatePaneDirection("Right") },

	-- Utilities
	{ key = "f", mods = "LEADER", action = wezterm.action.Search({ CaseInSensitiveString = "" }) }, -- search scrollback
	{ key = "L", mods = "LEADER", action = wezterm.action.ShowLauncher }, -- pick a shell (PowerShell/WSL/cmd)
}

-- ─────────────────────────────── misc niceties ───────────────────────────────
config.scrollback_lines = 10000 -- remember more history
config.default_cursor_style = "BlinkingBar"
config.audible_bell = "Disabled" -- no beep
config.adjust_window_size_when_changing_font_size = false

return config
