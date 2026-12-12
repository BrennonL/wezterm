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

function module.applyKeyBindings(config, myOS)
  -- ! If computer doesn't have left alt, need to change this
  if (myOS == "Windows") then
    config.leader = { key = "'", mods = "ALT", timeout_milliseconds = 2000 } -- ! This is if your machine doesn't support the alt button being leader.
  else
    config.leader = { key = "Alt", mods = "", timeout_milliseconds = 2000 }
  end
  config.keys = {
    { -- Close current tab
      key = 'q',
      mods = 'LEADER',
      action = wezterm.action.CloseCurrentTab {confirm = true}
    },
    { -- Paste
      key = "v",
      mods = "CTRL",
      action = wezterm.action.PasteFrom "Clipboard"	
    },
    { -- Copy
      key = "c",
      mods = "CTRL",
      action = wezterm.action.CopyTo "ClipboardAndPrimarySelection"    
    },
    { -- Delete current pane
      key = 'x',
      mods = 'LEADER',
      action = wezterm.action.CloseCurrentPane {confirm = false}
    },
    { -- Add new tab
      key = 'n',
      mods = 'LEADER',
      action = wezterm.action.SpawnTab "CurrentPaneDomain"
    },
    { -- Go to right tab
      key = "f",
      mods = "LEADER",
      action = wezterm.action.ActivateTabRelative(1)
    },
    { -- Go to left tab
      key = "a",
      mods = "LEADER",
      action = wezterm.action.ActivateTabRelative(-1)
    },
    { -- Add new window
      key = "w",
      mods = "LEADER",
      action = wezterm.action.SpawnWindow
    },
    { -- Horizontal split
      key = "\\",
      mods = "LEADER",
      action = wezterm.action.SplitHorizontal { domain = "CurrentPaneDomain" }
    },
    { -- Vertical split
      key = "-",
      mods = "LEADER",
      action = wezterm.action.SplitVertical { domain = "CurrentPaneDomain" }
    },
    { -- Activate pane left
      key = "j",
      mods = "LEADER",
      action = wezterm.action.ActivatePaneDirection "Left"
    },
    { -- Activate pane right
      key = "k",
      mods = "LEADER",
      action = wezterm.action.ActivatePaneDirection "Right"
    },
    { -- Activate pane up
      key = "h",
      mods = "LEADER",
      action = wezterm.action.ActivatePaneDirection "Up"
    },
    { -- Activate pane down
      key = "l",
      mods = "LEADER",
      action = wezterm.action.ActivatePaneDirection "Down"
    },
    { -- Adjust pane left
      key = "LeftArrow",
      mods = "LEADER",
      action = wezterm.action.AdjustPaneSize { "Left", 5 }
    },
    { -- Adjust pane right
      key = "RightArrow",
      mods = "LEADER",
      action = wezterm.action.AdjustPaneSize { "Right", 5 }
    },
    { -- Adjust pane up
      key = "UpArrow",
      mods = "LEADER",
      action = wezterm.action.AdjustPaneSize { "Up", 5 }
    },
    { -- Adjust pane left
      key = "DownArrow",
      mods = "LEADER",
      action = wezterm.action.AdjustPaneSize { "Down", 5 }
    },
  }
end

return module
