-- Rumda rice for LazyVim (a light rice, so tokyonight "day" as the base). `p` (the palette)
-- is prepended by home/rice/neovim.nix.
--
-- The syntax colours are NOT taken from the palette: they are the base16 colours of
-- Rumda's own neovim theme (common/nvim/lua/themes/rumda-light.lua in hexonide/rumda),
-- so code and markdown look like the original. Surfaces still come from the palette.
local b = {
  text = "#751000", -- base05: default text (the red-brown prose in markdown)
  text_alt = "#45373c", -- base06: current line number, strong text
  red = "#ab4637", -- base08: variables, properties, tags
  orange = "#8f5b3c", -- base09: numbers, constants, booleans
  yellow = "#c4835a", -- base0A: types, classes
  green = "#447028", -- base0B: strings
  cyan = "#a1694d", -- base0C: escapes, regex, support
  blue = "#426a79", -- base0D: functions, markdown headings
  purple = "#a1694d", -- base0E: keywords
  comment = "#c09b72", -- grey_fg: comments, line numbers
  black2 = "#f2cdac", -- cursorline, heading and code backgrounds
  line_bg = "#f7d5b7", -- statusline middle
  tab_text = "#5a3a25", -- statusline / tabline text
  mode_bg = "#4e2e1f", -- mode block
}

return {
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "day",
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
      on_colors = function(c)
        -- backgrounds
        c.bg = p.base
        c.bg_dark = p.base
        c.bg_float = p.base
        c.bg_sidebar = p.base
        c.bg_statusline = b.line_bg
        c.bg_highlight = b.black2
        c.bg_visual = p.overlay

        -- text
        c.fg = b.text
        c.fg_dark = b.text
        c.fg_gutter = b.comment
        c.comment = b.comment
        c.dark3 = b.comment
        c.dark5 = b.text
        c.border = p.accent
        c.terminal_black = p.black

        -- syntax colours (Rumda base16)
        c.red = b.red
        c.red1 = b.red
        c.orange = b.orange
        c.yellow = b.yellow
        c.green = b.green
        c.green1 = b.red -- properties
        c.green2 = b.green
        c.cyan = b.cyan
        c.teal = b.cyan
        c.blue = b.blue
        c.blue0 = p.overlay
        c.blue1 = b.yellow -- types
        c.blue2 = b.cyan
        c.blue5 = b.text -- operators, delimiters
        c.blue6 = b.cyan
        c.blue7 = p.overlay
        c.purple = b.purple
        c.magenta = b.purple
        c.magenta2 = b.purple
      end,
      on_highlights = function(hl, c)
        hl.CursorLine = { bg = b.black2 }
        hl.LineNr = { fg = b.comment }
        hl.CursorLineNr = { fg = b.text_alt, bold = true }
        hl.Visual = { bg = p.overlay }
        hl.Search = { bg = p.overlay, fg = p.alert }
        hl.IncSearch = { bg = p.alert, fg = p.base }
        hl.WinSeparator = { fg = p.overlay }
        hl.FloatBorder = { fg = p.accent, bg = "NONE" }
        hl.TabLineSel = { bg = p.base, fg = b.tab_text }
        hl.Comment = { fg = b.comment }

        -- Nix attribute names / properties
        hl["@variable.member"] = { fg = b.red }
        hl["@property"] = { fg = b.red }
        hl["@lsp.type.property"] = { fg = b.red }
        hl["@variable.parameter"] = { fg = b.red }

        -- markdown: blue bold headings on a soft block, like the original
        for i = 1, 6 do
          hl["RenderMarkdownH" .. i] = { fg = b.blue, bold = true }
          hl["RenderMarkdownH" .. i .. "Bg"] = { bg = b.black2, fg = b.blue, bold = true }
          hl["@markup.heading." .. i .. ".markdown"] = { fg = b.blue, bold = true }
        end
        hl["@markup.heading"] = { fg = b.blue, bold = true }
        hl.RenderMarkdownCode = { bg = b.black2, bold = true }
        hl.RenderMarkdownCodeInline = { bg = b.black2, bold = true }
        hl["@markup.strikethrough"] = { fg = b.comment, strikethrough = true }
      end,
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      -- same blocks as Rumda's statusline: dark mode block, tan section, light middle
      local function mode()
        return {
          a = { bg = b.mode_bg, fg = p.base, gui = "bold" },
          b = { bg = p.overlay, fg = b.tab_text },
          c = { bg = b.line_bg, fg = b.tab_text },
        }
      end

      opts.options = opts.options or {}
      opts.options.theme = {
        normal = mode(),
        insert = mode(),
        visual = mode(),
        replace = mode(),
        command = mode(),
        inactive = {
          a = { bg = b.line_bg, fg = b.comment },
          b = { bg = b.line_bg, fg = b.comment },
          c = { bg = b.line_bg, fg = b.comment },
        },
      }
    end,
  },

  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-day" } },
}
