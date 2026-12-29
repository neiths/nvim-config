return {
  "folke/tokyonight.nvim",
  opts = {
    style = "moon",
    dim_inactive = true,
    on_highlights = function(hl, c)
      -- Make inactive splits noticeably darker than the active window
      hl.NormalNC = { fg = c.fg_dark, bg = c.bg_dark1 }
      -- Clearer split divider
      hl.WinSeparator = { fg = c.blue7, bold = true }
      -- Brighter cursor line in the active window
      hl.CursorLine = { bg = "#343a59" }
      -- Distinct top winbar for active vs inactive windows
      hl.WinBar = { fg = c.blue, bg = c.bg_highlight, bold = true }
      hl.WinBarNC = { fg = c.dark3, bg = c.bg_dark1 }
    end,
  },
}
