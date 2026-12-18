-- ── UI / Theme configuration (Moonlit pastel) ─────────────────────────────────
-- Matches Sway / Noctalia / Foot palette:
--   base   #1a1b26
--   surface #1f2335
--   overlay #2a2f45
--   accent #7aa2f7
--   lavender #bb9af7
--   teal #7dcfff
--   green #9ece6a
--   amber #e0af68
--   red #f7768e

local palette = {
  base = "#1a1b26",
  surface = "#1f2335",
  overlay = "#2a2f45",
  muted = "#565f89",
  subtle = "#7982a9",
  text = "#c0caf5",
  accent = "#7aa2f7",
  lavender = "#bb9af7",
  teal = "#7dcfff",
  green = "#9ece6a",
  amber = "#e0af68",
  red = "#f7768e",
}

-- ── Catppuccin-mocha with Moonlit overrides ───────────────────────────────────
require("catppuccin").setup({
  flavour = "mocha",
  background = { light = "latte", dark = "mocha" },
  transparent_background = true,
  term_colors = false,
  dim_inactive = {
    enabled = false,
    shade = "dark",
    percentage = 0.80,
  },
  styles = {
    comments = { "italic" },
    conditionals = { "italic" },
    loops = {},
    functions = {},
    keywords = { "italic" },
    strings = {},
    variables = {},
    numbers = {},
    booleans = {},
    properties = {},
    types = {},
    operators = {},
  },
  color_overrides = {
    mocha = {
      base = palette.base,
      mantle = palette.base,
      crust = palette.base,
      surface0 = palette.surface,
      surface1 = palette.overlay,
      surface2 = palette.overlay,
      text = palette.text,
      rosewater = palette.red,
      flamingo = palette.red,
      pink = palette.lavender,
      mauve = palette.lavender,
      red = palette.red,
      maroon = palette.red,
      peach = palette.amber,
      yellow = palette.amber,
      green = palette.green,
      teal = palette.teal,
      sky = palette.teal,
      sapphire = palette.teal,
      blue = palette.accent,
      lavender = palette.lavender,
      subtext1 = palette.subtle,
      subtext0 = palette.muted,
      overlay2 = palette.overlay,
      overlay1 = palette.muted,
      overlay0 = palette.subtle,
    },
  },
  custom_highlights = function(colors)
    return {
      -- Line numbers
      LineNr = { fg = colors.subtext0 },
      CursorLineNr = { fg = colors.blue, style = { "bold" } },

      -- Floating windows (match Noctalia panels)
      NormalFloat = { bg = palette.surface, fg = colors.text },
      FloatBorder = { fg = colors.blue, bg = palette.surface },
      FloatTitle = { fg = colors.lavender, bg = palette.surface, style = { "bold" } },

      -- Telescope
      TelescopeBorder = { fg = colors.blue, bg = palette.base },
      TelescopeNormal = { bg = palette.base },
      TelescopePromptNormal = { bg = palette.surface },
      TelescopePromptBorder = { fg = colors.blue, bg = palette.surface },
      TelescopePromptTitle = { fg = colors.lavender, bg = palette.surface, style = { "bold" } },
      TelescopePreviewTitle = { fg = colors.green, bg = palette.surface, style = { "bold" } },
      TelescopeResultsTitle = { fg = colors.subtle, bg = palette.surface, style = { "bold" } },
      TelescopeSelection = { bg = palette.overlay, fg = colors.text },
      TelescopeSelectionCaret = { fg = colors.teal },

      -- LSP
      DiagnosticVirtualTextError = { fg = colors.red, bg = palette.base },
      DiagnosticVirtualTextWarn = { fg = colors.amber, bg = palette.base },
      DiagnosticVirtualTextInfo = { fg = colors.teal, bg = palette.base },
      DiagnosticVirtualTextHint = { fg = colors.lavender, bg = palette.base },
      DiagnosticUnderlineError = { sp = colors.red, style = { "undercurl" } },
      DiagnosticUnderlineWarn = { sp = colors.amber, style = { "undercurl" } },
      DiagnosticUnderlineInfo = { sp = colors.teal, style = { "undercurl" } },
      DiagnosticUnderlineHint = { sp = colors.lavender, style = { "undercurl" } },

      -- Completion menu
      Pmenu = { bg = palette.surface, fg = colors.text },
      PmenuSel = { bg = palette.overlay, fg = colors.text },
      PmenuBorder = { fg = colors.blue, bg = palette.surface },

      -- Statusline / tabline
      StatusLine = { bg = palette.base, fg = colors.subtle },
      StatusLineNC = { bg = palette.base, fg = colors.muted },
      TabLine = { bg = palette.surface, fg = colors.subtle },
      TabLineSel = { bg = palette.overlay, fg = colors.text },
      TabLineFill = { bg = palette.base },

      -- Visual selection
      Visual = { bg = palette.overlay, fg = colors.text },

      -- Search
      Search = { bg = palette.amber, fg = palette.base },
      IncSearch = { bg = colors.blue, fg = palette.base },

      -- Cursor
      CursorLine = { bg = palette.surface },
      CursorColumn = { bg = palette.surface },
    }
  end,
  integrations = {
    cmp = true,
    gitsigns = true,
    nvimtree = true,
    treesitter = true,
    notify = true,
    telescope = true,
    which_key = true,
    lsp_trouble = true,
    mason = true,
    noice = true,
    lsp_saga = false,
    markdown = true,
    mini = true,
    indent_blankline = {
      enabled = true,
      scope_color = "lavender",
      colored_indent_levels = false,
    },
    native_lsp = {
      enabled = true,
      virtual_text = {
        errors = { "italic" },
        hints = { "italic" },
        warnings = { "italic" },
        information = { "italic" },
      },
      underlines = {
        errors = { "undercurl" },
        hints = { "undercurl" },
        warnings = { "undercurl" },
        information = { "undercurl" },
      },
      inlay_hints = {
        background = true,
      },
    },
    fzf = true,
    rainbow_delimiters = true,
  },
})

-- ── Terminal colors (to match foot palette) ───────────────────────────────────
vim.g.terminal_color_0 = palette.base
vim.g.terminal_color_1 = palette.red
vim.g.terminal_color_2 = palette.green
vim.g.terminal_color_3 = palette.amber
vim.g.terminal_color_4 = palette.accent
vim.g.terminal_color_5 = palette.lavender
vim.g.terminal_color_6 = palette.teal
vim.g.terminal_color_7 = palette.text
vim.g.terminal_color_8 = palette.muted
vim.g.terminal_color_9 = palette.red
vim.g.terminal_color_10 = palette.green
vim.g.terminal_color_11 = palette.amber
vim.g.terminal_color_12 = palette.accent
vim.g.terminal_color_13 = palette.lavender
vim.g.terminal_color_14 = palette.teal
vim.g.terminal_color_15 = palette.text
