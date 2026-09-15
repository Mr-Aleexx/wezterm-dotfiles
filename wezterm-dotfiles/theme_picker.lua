local wezterm = require("wezterm")
local act = wezterm.action

local M = {}

function M.theme_switcher(window, pane)
  local schemes = wezterm.get_builtin_color_schemes()
  local choices = {}

  for name, _ in pairs(schemes) do
    table.insert(choices, {
      label = name,
    })
  end

  table.sort(choices, function(a, b)
    return a.label < b.label
  end)

  window:perform_action(
    act.InputSelector({
      title = "Pick a Theme",
      choices = choices,
      fuzzy = true,

      action = wezterm.action_callback(function(inner_window, _, _, label)
        inner_window:set_config_overrides({
          color_scheme = label,
        })
      end),
    }),
    pane
  )
end

return M
