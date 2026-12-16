-- Gentoo rice for LazyVim. `p` (the palette) is prepended by home/rice/neovim.nix,
-- so colours are edited in home/rice/palettes/gentoo.nix, not here.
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

        -- syntax colours
        c.red = p.red
        c.red1 = p.red
        c.orange = p.alert
        c.yellow = p.brightYellow
        c.green = p.green
        c.green1 = p.brightGreen
        c.green2 = p.green
        c.cyan = p.cyan
        c.teal = p.cyan
        c.blue = p.accent
        c.blue0 = p.overlay
        c.blue1 = p.accent2
        c.blue2 = p.accent2
        c.blue5 = p.brightCyan
        c.blue6 = p.brightCyan
        c.blue7 = p.overlay
        c.purple = p.magenta
        c.magenta = p.magenta
        c.magenta2 = p.brightMagenta
      end,
      on_highlights = function(hl, c)
        hl.CursorLine = { bg = p.surface }
        hl.LineNr = { fg = p.dim }
        hl.CursorLineNr = { fg = p.accent, bold = true }
        hl.Visual = { bg = p.overlay }
        hl.Search = { bg = p.overlay, fg = p.alert }
        hl.IncSearch = { bg = p.alert, fg = p.bg }
        hl.WinSeparator = { fg = p.overlay }
        hl.FloatBorder = { fg = p.accent, bg = "NONE" }
        hl.TabLineSel = { bg = p.accent, fg = p.bg }

        -- Nix attribute names / properties
        hl["@variable.member"] = { fg = p.accent2 }
        hl["@property"] = { fg = p.accent2 }
        hl["@lsp.type.property"] = { fg = p.accent2 }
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
