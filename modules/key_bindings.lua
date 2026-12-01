local wezterm = require("wezterm")
local colors = require("modules.colors")

local module = {}



wezterm.on("update-status", function(window, _)
  local leader_symbol = utf8.char(0x1f680)
  local prefix = ""
  if window:leader_is_active() then
    prefix = " " .. leader_symbol .. " "
  end

  window:set_left_status(wezterm.format {
    { Background = { Color = colors.red } },
    { Text = prefix },
  })
end)

function module.applyKeyBindings(config)
  -- ! If computer doesn't have left alt, need to change this
  config.leader = { key = "RightAlt", mods = "", timeout_milliseconds = 2000 }

  config.keys = {
    {
      key = 'w',
      mods = 'LEADER',
      action = wezterm.action.CloseCurrentTab {confirm = true}
    }
  }
end

return module