local wezterm = require "wezterm"
local colors = require "modules.colors"

local module = {}

local function tab_title(tab_data)
  local title = tab_data.tab_title
  if title and #title > 0 then
    return title
  end
  return tab_data.active_pane.title
end

wezterm.on(
  'format-tab-title',
  function (tab, tabs, panes, config, hover, max_width)
    -- local SOLID_LEFT_ARROW = wezterm.nerdfonts.pl_right_hard_divider
    -- local SOLID_RIGHT_ARROW = wezterm.nerdfonts.pl_left_hard_divider

    local SOLID_LEFT_ARROW = ""
    local SOLID_RIGHT_ARROW = ""
    local edge_background = "#2E343C"
    local background = "#2E343C"
    local foreground = "#DCD7BA"
    local edge_foreground = background
    if tab.is_active then
        -- background = "#35A770" 
        background = "#76946A"
        foreground = "#2E343C"
    elseif hover then
      background = "#DCD7BA"
      foreground = "#2E343C"
    end
    local title = " " .. tab.tab_index .. ": " .. tab_title(tab) .. " "


    return {
      { Background = { Color = background } },
      { Foreground = { Color = foreground } },
      { Text = SOLID_LEFT_ARROW },
      { Background = { Color = background } },
      { Foreground = { Color = foreground } },
      { Text = title },
      { Background = { Color = background } },
      { Foreground = { Color = foreground } },
      { Text = SOLID_RIGHT_ARROW },
    }
  end
)

--- applyColorScheme sets the color scheme of the config
-- @param config - the config object where settings are stored
function module.applyColorScheme(config)
  -- config.color_scheme = 'Glacier'
  config.color_scheme = 'Kanagawa (Gogh)'
end

--- applyTabBarConfig configures the tab bar settings
-- @param config - the config object where settings are stored
function module.applyTabBarConfig(config)
  config.tab_bar_at_bottom = true
  config.use_fancy_tab_bar = false
  config.tab_and_split_indices_are_zero_based = true
end

function module.windowConfig(config)
  -- config.window_decorations = "RESIZE"
end



function module.setFontConfig(config)
  config.font_size = 14
end

return module