local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Amber Strata: a modern terminal built around an amber CRT palette.

config.term = 'wezterm'
config.front_end = 'WebGpu'
config.max_fps = 120

-- Terminus is the same face used by the Konsole profile. Horizontal LCD
-- rendering gives its strokes a little more body without making it blurry.
config.font = wezterm.font('Terminus (TTF)', {
  weight = 'Medium',
  stretch = 'Normal',
  style = 'Normal',
})
config.font_size = 15
config.freetype_load_target = 'HorizontalLcd'
config.freetype_render_target = 'HorizontalLcd'
config.line_height = 1.08
config.cell_width = 1.0

-- Ported exactly from CoolRetroTermAmber.colorscheme.
config.colors = {
  foreground = '#ea851d',
  background = '#100902',
  cursor_bg = '#ffaa20',
  cursor_fg = '#100902',
  cursor_border = '#ffaa20',
  selection_fg = '#ffd080',
  selection_bg = '#6a3c0d',

  ansi = {
    '#100902', '#b9370c', '#787012', '#eb9114',
    '#5c3614', '#a53e22', '#866f26', '#dc841c',
  },
  brights = {
    '#6a3c0d', '#ff6918', '#cdaa24', '#ffcd3e',
    '#b97a26', '#f57d3e', '#f2b748', '#ffb840',
  },

  tab_bar = {
    background = '#0b0601',
    active_tab = {
      bg_color = '#ea851d',
      fg_color = '#100902',
      intensity = 'Bold',
    },
    inactive_tab = {
      bg_color = '#1b0f04',
      fg_color = '#8c5012',
    },
    inactive_tab_hover = {
      bg_color = '#3a2008',
      fg_color = '#ffb840',
      italic = true,
    },
    new_tab = {
      bg_color = '#0b0601',
      fg_color = '#8c5012',
    },
    new_tab_hover = {
      bg_color = '#3a2008',
      fg_color = '#ffb840',
    },
  },
}

-- Solid black-brown gives the KWin bloom shader clean pixels to work with.
config.window_background_opacity = 1.0
config.text_background_opacity = 1.0

-- Modern framing: compact integrated tabs and comfortable breathing room.
config.window_decorations = 'INTEGRATED_BUTTONS|RESIZE'
-- The native tab bar supplies interactive close controls. WezTerm does not
-- have a traditional File/Edit/View menu bar; its command palette fills that
-- role (Ctrl+Shift+P).
config.use_fancy_tab_bar = true
config.hide_tab_bar_if_only_one_tab = false
config.tab_bar_at_bottom = false
config.tab_max_width = 28
config.show_new_tab_button_in_tab_bar = true
config.window_frame = {
  font = wezterm.font('Terminus (TTF)', { weight = 'Medium' }),
  font_size = 12,
  active_titlebar_bg = '#0b0601',
  inactive_titlebar_bg = '#080400',
  active_titlebar_fg = '#ea851d',
  inactive_titlebar_fg = '#8c5012',
  button_fg = '#ea851d',
  button_bg = '#0b0601',
  button_hover_fg = '#100902',
  button_hover_bg = '#ffb840',
}
config.window_padding = {
  left = 14,
  right = 14,
  top = 10,
  bottom = 10,
}

-- Small native animations. These stay subtle enough for everyday use.
config.default_cursor_style = 'BlinkingBlock'
config.cursor_blink_rate = 650
config.cursor_blink_ease_in = 'EaseIn'
config.cursor_blink_ease_out = 'EaseOut'
config.visual_bell = {
  fade_in_function = 'EaseIn',
  fade_in_duration_ms = 55,
  fade_out_function = 'EaseOut',
  fade_out_duration_ms = 160,
  target = 'CursorColor',
}
config.audible_bell = 'Disabled'

-- Everyday controls that would normally appear in an application menu.
config.keys = {
  {
    key = 'w',
    mods = 'CTRL',
    action = wezterm.action.CloseCurrentTab { confirm = true },
  },
  {
    key = 'p',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.ActivateCommandPalette,
  },
}

-- The shared title gives KWin a stable way to identify this terminal.
wezterm.on('format-window-title', function(tab)
  local title = tab.active_pane.title
  if title == '' then
    return 'Amber Strata'
  end
  return 'Amber Strata — ' .. title
end)

wezterm.on('format-tab-title', function(tab)
  local index = tab.tab_index + 1
  local title = tab.active_pane.title
  if title == '' then
    title = 'shell'
  end
  return string.format(' %d  %s ', index, title)
end)

return config
