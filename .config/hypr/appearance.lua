local colors = require("colors")

hl.config({
  general = {
    gaps_in = 12,
    gaps_out = 24,
    border_size = 2,
    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",
    col = {
      active_border = colors.color_active,
      inactive_border = colors.color_inactive,
    }
  },
  decoration = {
    rounding = 0,
    rounding_power = 0,
    active_opacity = 1.0,
    inactive_opacity = 0.8,
    shadow = {
      enabled = true,
      range = 0,
      render_power = 1,
      color = colors.color_shadow,
      sharp = true,
      offset = { 8, 8 }
    },
    blur = {
      enabled = true,
      size = 8,
      passes = 4,
      vibrancy = 0.1696
    }
  },
  animations = {
    enabled = true,
  }
})