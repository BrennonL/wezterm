local view = require("modules.appearance")
local keys = require("modules.key_bindings")
local wezterm = require "wezterm"

local myOS = "Windows" -- Use if using windows operating system

-- Initialize config structure
local config = {}
if wezterm.config_builder then
    config = wezterm.config_builder()
end

if myOS == "Windows" then
    config.default_domain = "WSL:FedoraLinux-45"
end

-- Apply configurations
config.automatically_reload_config = true
config.window_close_confirmation = "NeverPrompt"
view.applyColorScheme(config)
view.applyTabBarConfig(config)
-- view.windowConfig(config)
view.setFontConfig(config)
keys.applyKeyBindings(config, myOS)

return config
