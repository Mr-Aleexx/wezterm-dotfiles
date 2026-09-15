local M = {}

function M.apply(config)
  config.default_prog = { "wsl.exe" }
  config.audible_bell = "Disabled"
  config.max_fps = 240
  config.animation_fps = 240
  config.window_decorations = "RESIZE"

  config.enable_tab_bar = true
  config.tab_bar_at_bottom = true
  config.use_fancy_tab_bar = false
  config.tab_max_width = 50
  config.tab_and_split_indices_are_zero_based = false
  config.enable_kitty_graphics = true
end

return M
