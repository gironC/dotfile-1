local colors = require("colors")

hl.config({
  general = {
    gaps_in = 16,
    gaps_out = 32,
    border_size = 0,
    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",
    col = {
      active_border = colors.color_active,
      inactive_border = colors.color_inactive,
    }
  },
  decoration = {
    rounding = 16,
    rounding_power = 2,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    shadow = {
      enabled = true,
      range = 4,
      render_power = 1,
      color = colors.color_shadow,
      color_inactive = colors.color_shadow_inactive,
      offset = { 0, 0 },
      sharp = false
    },
    blur = {
      enabled = true,
      size = 4,
      passes = 4,
      vibrancy = 0.1696
    }
  },
  animations = {
    enabled = true,
  }
})