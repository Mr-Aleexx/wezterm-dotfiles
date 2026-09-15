local wezterm = require("wezterm")
local M = {}

function M.apply(config)
  config.leader = { key = "q", mods = "CTRL", timeout_milliseconds = 2000 }

  config.keys = {
    { mods = "CTRL", key = "t", action = wezterm.action.SpawnTab("CurrentPaneDomain") },
    { mods = "CTRL", key = "z", action = wezterm.action.CloseCurrentPane { confirm = true } },

	{ mods = "CTRL|SHIFT", key = "t", action = wezterm.action.EmitEvent("open-theme-picker") },

    { mods = "LEADER", key = "b", action = wezterm.action.ActivateTabRelative(-1) },
    { mods = "LEADER", key = "n", action = wezterm.action.ActivateTabRelative(1) },

    { mods = "LEADER", key = "\\", action = wezterm.action.SplitHorizontal { domain = "CurrentPaneDomain" } },
    { mods = "LEADER", key = "-",  action = wezterm.action.SplitVertical   { domain = "CurrentPaneDomain" } },

    { mods = "LEADER", key = "LeftArrow",  action = wezterm.action.ActivatePaneDirection("Left") },
    { mods = "LEADER", key = "DownArrow",  action = wezterm.action.ActivatePaneDirection("Down") },
    { mods = "LEADER", key = "UpArrow",    action = wezterm.action.ActivatePaneDirection("Up") },
    { mods = "LEADER", key = "RightArrow", action = wezterm.action.ActivatePaneDirection("Right") },

    { mods = "ALT", key = "LeftArrow",  action = wezterm.action.AdjustPaneSize { "Left",  5 } },
    { mods = "ALT", key = "RightArrow", action = wezterm.action.AdjustPaneSize { "Right", 5 } },
    { mods = "ALT", key = "DownArrow",  action = wezterm.action.AdjustPaneSize { "Down",  5 } },
    { mods = "ALT", key = "UpArrow",    action = wezterm.action.AdjustPaneSize { "Up",    5 } },
  }

  for i = 0, 9 do
    table.insert(config.keys, {
      mods = "LEADER",
      key = tostring(i),
      action = wezterm.action.ActivateTab(i),
    })
  end
end

return M
