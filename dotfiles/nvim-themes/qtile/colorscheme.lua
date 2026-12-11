return {
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "night",
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
      on_colors = function(c)
        -- backgrounds (kept dark on purpose)
        c.bg = "#0a0a0f"
        c.bg_dark = "#0a0a0f"
        c.bg_float = "#0a0a0f"
        c.bg_sidebar = "#0a0a0f"
        c.bg_statusline = "#0a0a0f"
        c.bg_highlight = "#14111f"
        c.bg_visual = "#2a2145"

        -- text
        c.fg = "#d4d4dc"
        c.fg_dark = "#d4d4dc"
        c.fg_gutter = "#7a77a0"
        c.comment = "#8b88a8"
        c.border = "#a78bfa"

        -- syntax colors
        c.red = "#fb7185"
        c.orange = "#fda4af"
        c.yellow = "#c4b5fd"
        c.green = "#c47bff"
        c.cyan = "#f0abfc"
        c.teal = "#e879f9"
        c.blue = "#8f7bff"
        c.blue1 = "#a78bfa"
        c.purple = "#c084fc"
        c.magenta = "#d8b4fe"

        -- extra slots that were still producing light blue / teal
        c.green1 = "#e9a8ff"
        c.green2 = "#d8b4fe"
        c.blue0 = "#6d5bb0"
        c.blue2 = "#c4b5fd"
        c.blue5 = "#f0abfc"
        c.blue6 = "#e9d5ff"
        c.blue7 = "#4c3f8a"
      end,
      on_highlights = function(hl, c)
        hl.CursorLine = { bg = "#14111f" }
        hl.LineNr = { fg = "#7a77a0" }
        hl.CursorLineNr = { fg = "#c47bff", bold = true }
        hl.Visual = { bg = "#a78bfa", fg = "#0a0a0f" }
        hl.WinSeparator = { fg = "#6d5bb0" }
        hl.FloatBorder = { fg = "#a78bfa", bg = "NONE" }
        hl.TabLineSel = { bg = "#a78bfa", fg = "#0a0a0f" }

        -- Nix attribute names / properties
        hl["@variable.member"] = { fg = "#e9a8ff" }
        hl["@property"] = { fg = "#e9a8ff" }
        hl["@lsp.type.property"] = { fg = "#e9a8ff" }
      end,
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local function mode(accent)
        return {
          a = { bg = accent, fg = "#0a0a0f", gui = "bold" },
          b = { bg = "#2a2145", fg = "#e9d5ff" },
          c = { bg = "NONE", fg = "#d4d4dc" },
        }
      end

      opts.options = opts.options or {}
      opts.options.theme = {
        normal = mode("#a78bfa"),
        insert = mode("#c47bff"),
        visual = mode("#f0abfc"),
        replace = mode("#fb7185"),
        command = mode("#d8b4fe"),
        inactive = {
          a = { bg = "NONE", fg = "#8b88a8" },
          b = { bg = "NONE", fg = "#8b88a8" },
          c = { bg = "NONE", fg = "#8b88a8" },
        },
      }
    end,
  },

  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-night" } },
}
