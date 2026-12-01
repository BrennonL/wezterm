
local wezterm = require 'wezterm'
local view = require 'modules.appearance'
local keys = require 'modules.key_bindings'

-- Initialize config structure
local config = {}
-- if wezterm.config_builder then
--     config = wezterm.config_builder()
-- end

-- Apply configurations
config.automatically_reload_config = true
view.applyColorScheme(config)
view.applyTabBarConfig(config)
-- view.windowConfig(config)
view.setFontConfig(config)
keys.applyKeyBindings(config)


return config