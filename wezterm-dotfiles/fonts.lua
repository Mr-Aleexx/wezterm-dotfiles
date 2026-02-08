local wezterm = require("wezterm")
local M = {}

function M.apply(config)
  config.font = wezterm.font("JetBrains Mono")
  config.font_size = 13
end

return M
