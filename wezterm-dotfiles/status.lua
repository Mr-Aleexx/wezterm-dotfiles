local wezterm = require("wezterm")
local M = {}

local leader_prefix = utf8.char(0x1f30a)

function M.setup(wezterm)
  wezterm.on("update-status", function(window, _)
    local prefix = window:leader_is_active() and (" " .. leader_prefix) or ""
    window:set_left_status(prefix)
  end)
end

return M
