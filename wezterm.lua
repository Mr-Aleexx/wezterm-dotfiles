local wezterm = require("wezterm")
local config = wezterm.config_builder()

local dotfiles = require("wezterm-dotfiles")

dotfiles.options.apply(config)
dotfiles.fonts.apply(config)
dotfiles.colors.apply(config)
dotfiles.keys.apply(config)

dotfiles.tab_bar.setup(wezterm, config)
dotfiles.status.setup(wezterm)

wezterm.on("open-theme-picker", dotfiles.theme_picker.theme_switcher)

return config
