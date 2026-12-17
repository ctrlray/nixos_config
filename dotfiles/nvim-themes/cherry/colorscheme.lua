-- Cherry rice for LazyVim. `p` (the palette) is prepended by home/rice/neovim.nix, so
-- the surfaces (background, selection, borders, statusline) are edited in
-- home/rice/palettes/cherry.nix. The syntax colours are this rice's own and live in
-- `syn` below, because the 16 terminal colours of a palette are too few and too close to
-- tell code roles apart.
--
-- one hue: functions the strongest red, keywords a step lighter, properties pale cherry; salmon numbers and coral builtins are the only warm tones
local syn = {
  keyword  = "#ff4d5e", -- keywords, return, import
  func     = "#ff2a3d", -- functions, methods, builtin functions
  string   = "#d9606a", -- strings, regex
  number   = "#ffb199", -- numbers, booleans, constants, true/false/null
  type     = "#ffb0b8", -- types, classes
  property = "#ff8791", -- attribute names / fields (the bulk of Nix and config files)
  operator = "#d8a8ae", -- operators, delimiters
  param    = "#ffcdb9", -- function parameters
  builtin  = "#ff7a5c", -- self / this, builtin variables, errors
  special  = "#ffc2c8", -- modules, imports, preprocessor, escapes, links
  comment  = "#b0707a", -- comments (dimmer than text, still readable)
}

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
        c.comment = syn.comment
        c.dark3 = p.dim
        c.dark5 = p.white
        c.border = p.accent
        c.terminal_black = p.surface

        -- base colour slots, taken from `syn` so everything that uses them (diagnostics,
        -- neo-tree, which-key, markdown, ...) follows the rice
        c.red = syn.builtin
        c.red1 = syn.builtin
        c.orange = syn.number
        c.yellow = syn.param
        c.green = syn.string
        c.green1 = syn.property
        c.green2 = syn.string
        c.cyan = syn.special
        c.teal = syn.special
        c.blue = syn.func
        c.blue0 = p.overlay
        c.blue1 = syn.type
        c.blue2 = syn.type
        c.blue5 = syn.operator
        c.blue6 = syn.special
        c.blue7 = p.overlay
        c.purple = syn.keyword
        c.magenta = syn.keyword
        c.magenta2 = syn.builtin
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

        -- syntax: set explicitly so every role keeps its own colour
        hl.Comment = { fg = syn.comment, italic = true }
        hl["@comment"] = { fg = syn.comment, italic = true }

        hl.Keyword = { fg = syn.keyword, italic = true }
        hl["@keyword"] = { fg = syn.keyword, italic = true }
        hl["@keyword.function"] = { fg = syn.keyword, italic = true }
        hl["@keyword.return"] = { fg = syn.keyword, italic = true }
        hl["@keyword.import"] = { fg = syn.special, italic = true }
        hl["@keyword.operator"] = { fg = syn.keyword }
        hl.Statement = { fg = syn.keyword }
        hl.Conditional = { fg = syn.keyword, italic = true }
        hl.Repeat = { fg = syn.keyword, italic = true }
        hl.Exception = { fg = syn.keyword, italic = true }

        hl.Function = { fg = syn.func }
        hl["@function"] = { fg = syn.func }
        hl["@function.call"] = { fg = syn.func }
        hl["@function.method"] = { fg = syn.func }
        hl["@function.method.call"] = { fg = syn.func }
        hl["@function.builtin"] = { fg = syn.func, bold = true }
        hl["@constructor"] = { fg = syn.type }

        hl.String = { fg = syn.string }
        hl["@string"] = { fg = syn.string }
        hl["@string.escape"] = { fg = syn.special, bold = true }
        hl["@string.regexp"] = { fg = syn.special }

        hl.Number = { fg = syn.number }
        hl.Float = { fg = syn.number }
        hl.Boolean = { fg = syn.number, bold = true }
        hl.Constant = { fg = syn.number }
        hl["@number"] = { fg = syn.number }
        hl["@boolean"] = { fg = syn.number, bold = true }
        hl["@constant"] = { fg = syn.number }
        hl["@constant.builtin"] = { fg = syn.number, bold = true }

        hl.Type = { fg = syn.type }
        hl["@type"] = { fg = syn.type }
        hl["@type.builtin"] = { fg = syn.type, italic = true }

        hl.Operator = { fg = syn.operator }
        hl["@operator"] = { fg = syn.operator }
        hl.Delimiter = { fg = syn.operator }
        hl["@punctuation.bracket"] = { fg = p.white }
        hl["@punctuation.delimiter"] = { fg = syn.operator }
        hl["@punctuation.special"] = { fg = syn.operator }

        hl.PreProc = { fg = syn.special }
        hl.Include = { fg = syn.special }
        hl["@module"] = { fg = syn.special }
        hl["@attribute"] = { fg = syn.special }
        hl.Special = { fg = syn.special }

        hl.Identifier = { fg = p.text }
        hl["@variable"] = { fg = p.text }
        hl["@variable.builtin"] = { fg = syn.builtin, italic = true }
        hl["@variable.parameter"] = { fg = syn.param, italic = true }

        -- Nix attribute names / properties
        hl["@variable.member"] = { fg = syn.property }
        hl["@property"] = { fg = syn.property }
        hl["@lsp.type.property"] = { fg = syn.property }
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
        insert = mode(syn.string),
        visual = mode(p.alert),
        replace = mode(syn.builtin),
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
