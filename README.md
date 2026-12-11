# wezterm
My wezterm configuration


# Usage
If using linux place this directory into `~/.config` and make sure to install
Wezterm.

# Software Structure
`wezterm.lua` is the main entry point of the configuration. It pulls the
functions `applyColorsScheme()`, `applyTabBarConfig()`, and `setFontConfig()`
from `~/modules/appearance`. The `applyKeyBindings()` comes from 
`~/modules/key_bindings.lua`. The `appearance.lua` file contains the call back
(`wezterm.on()`) which modifies the color of the activated tabs in the tab bar.
The `~/modules/key_bindings` also contains a callback which adds a little red
box next to the tabs with a rocket emoji to signify the leader key is active.