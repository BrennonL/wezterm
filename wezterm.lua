local wezterm = require 'wezterm'
local view = require 'modules.appearance'

-- Initialize config structure
local config = {}

-- Apply configurations
config.automatically_reload_config = true
view.applyColorScheme(config)
view.applyTabBarConfig(config)
-- view.windowConfig(config)
view.setFontConfig(config)

return config