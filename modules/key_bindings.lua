local wezterm = require("wezterm")
local colors = require("modules.colors")

local module = {}

wezterm.on("update_status", function(window, _)
  local leader_symbol = utf8.char(0x1f30a)
  local prefix = ""
  if window:leader_is_active() then
    prefix = " " .. leader_symbol
    -- local solid_left_arrow = wezterm.nerdfonts.pl_right_hard_divider
  end

  window:set_left_status(wezterm.format {
    { Background = { Color = colors.red } },
    { Text = prefix }
  })

end)

function module.applyKeyBindings(config)
  config.leader = { key = "q", mods = "ALT", timeout_milliseconds = 2000 }

  config.keys = {
    {
      key = 'w',
      mods = 'LEADER',
      action = wezterm.action.CloseCurrentTab {confirm = true}
    }
  }
end

return module