-- Rose rice for LazyVim. `p` (the palette) is prepended by home/rice/neovim.nix,
-- so colours are edited in home/rice/palettes/rose.nix, not here.
--
-- Syntax roles (each its own hue, so code is readable and clearly "rose"):
--   keywords rose · functions pale rose · strings pistachio · numbers apricot
--   types sky · operators seafoam · parameters light apricot · properties orchid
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
        -- backgrounds
        c.bg = p.bg
        c.bg_dark = p.bg
        c.bg_float = p.bg
        c.bg_sidebar = p.bg
        c.bg_statusline = p.bg
        c.bg_highlight = p.surface
        c.bg_visual = p.overlay

        -- text
        c.fg = p.text
        c.fg_dark = p.white
        c.fg_gutter = p.dim
        c.comment = p.dim
        c.dark3 = p.dim
        c.dark5 = p.white
        c.border = p.accent
        c.terminal_black = p.surface

        -- base colour slots (UI elements that use them follow along)
        c.red = p.red
        c.red1 = p.red
        c.orange = p.yellow
        c.yellow = p.brightYellow
        c.green = p.green
        c.green1 = p.brightGreen
        c.green2 = p.green
        c.cyan = p.cyan
        c.teal = p.cyan
        c.blue = p.accent2
        c.blue0 = p.overlay
        c.blue1 = p.blue
        c.blue2 = p.blue
        c.blue5 = p.brightCyan
        c.blue6 = p.brightCyan
        c.blue7 = p.overlay
        c.purple = p.accent
        c.magenta = p.magenta
        c.magenta2 = p.brightMagenta
      end,
      on_highlights = function(hl, c)
        -- editor UI
        hl.CursorLine = { bg = p.surface }
        hl.LineNr = { fg = p.dim }
        hl.CursorLineNr = { fg = p.accent, bold = true }
        hl.Visual = { bg = p.overlay }
        hl.Search = { bg = p.overlay, fg = p.alert }
        hl.IncSearch = { bg = p.alert, fg = p.bg }
        hl.WinSeparator = { fg = p.overlay }
        hl.FloatBorder = { fg = p.accent, bg = "NONE" }
        hl.TabLineSel = { bg = p.accent, fg = p.bg }

        -- syntax: set explicitly so every role has its own colour
        hl.Comment = { fg = p.dim, italic = true }
        hl["@comment"] = { fg = p.dim, italic = true }

        hl.Keyword = { fg = p.accent, italic = true }
        hl["@keyword"] = { fg = p.accent, italic = true }
        hl["@keyword.function"] = { fg = p.accent, italic = true }
        hl["@keyword.return"] = { fg = p.accent, italic = true }
        hl["@keyword.import"] = { fg = p.accent, italic = true }
        hl.Statement = { fg = p.accent }
        hl.Conditional = { fg = p.accent, italic = true }
        hl.Repeat = { fg = p.accent, italic = true }

        hl.Function = { fg = p.accent2 }
        hl["@function"] = { fg = p.accent2 }
        hl["@function.call"] = { fg = p.accent2 }
        hl["@function.method"] = { fg = p.accent2 }
        hl["@function.builtin"] = { fg = p.accent2, bold = true }

        hl.String = { fg = p.green }
        hl["@string"] = { fg = p.green }
        hl["@string.escape"] = { fg = p.brightGreen, bold = true }

        hl.Number = { fg = p.yellow }
        hl.Float = { fg = p.yellow }
        hl.Boolean = { fg = p.yellow, bold = true }
        hl.Constant = { fg = p.yellow }
        hl["@number"] = { fg = p.yellow }
        hl["@boolean"] = { fg = p.yellow, bold = true }
        hl["@constant"] = { fg = p.yellow }
        hl["@constant.builtin"] = { fg = p.yellow, bold = true }

        hl.Type = { fg = p.blue }
        hl["@type"] = { fg = p.blue }
        hl["@type.builtin"] = { fg = p.blue, italic = true }
        hl["@constructor"] = { fg = p.magenta }

        hl.Operator = { fg = p.cyan }
        hl["@operator"] = { fg = p.cyan }
        hl["@punctuation.bracket"] = { fg = p.white }
        hl["@punctuation.delimiter"] = { fg = p.dim }

        hl["@variable"] = { fg = p.text }
        hl["@variable.parameter"] = { fg = p.brightYellow, italic = true }

        -- Nix attribute names / properties
        hl["@variable.member"] = { fg = p.brightMagenta }
        hl["@property"] = { fg = p.brightMagenta }
        hl["@lsp.type.property"] = { fg = p.brightMagenta }
      end,
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local function mode(accent)
        return {
          a = { bg = accent, fg = p.bg, gui = "bold" },
          b = { bg = p.surface, fg = p.text },
          c = { bg = "NONE", fg = p.text },
        }
      end

      opts.options = opts.options or {}
      opts.options.theme = {
        normal = mode(p.accent),
        insert = mode(p.green),
        visual = mode(p.alert),
        replace = mode(p.red),
        command = mode(p.accent2),
        inactive = {
          a = { bg = "NONE", fg = p.dim },
          b = { bg = "NONE", fg = p.dim },
          c = { bg = "NONE", fg = p.dim },
        },
      }
    end,
  },

  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-night" } },
}
