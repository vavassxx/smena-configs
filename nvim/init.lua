-- ════════════════════════════════════════════════════════════════════════════════
-- Neovim entry point — bootstraps lazy.nvim + AstroNvim (Moonlit pastel theme)
-- ════════════════════════════════════════════════════════════════════════════════

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Leader keys (set before loading plugins)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Load user configuration (returns AstroNvim opts table)
local user = require("user")

-- Setup lazy.nvim with AstroNvim + community plugins
require("lazy").setup({
  {
    "AstroNvim/AstroNvim",
    version = "^4",
    import = "astronvim.plugins",
    opts = user,
  },
  { import = "plugins" },
}, {
  install = { colorscheme = { user.colorscheme or "catppuccin-mocha" } },
  ui = {
    border = "rounded",
    icons = {
      cmd = " ",
      config = "",
      event = "",
      ft = " ",
      init = " ",
      import = " ",
      loaded = "●",
      not_loaded = "○",
      plugin = " ",
      runtime = " ",
      source = " ",
      start = "",
      task = "✔ ",
      lazy = "󰒲 ",
    },
  },
  checker = { enabled = false },
  change_detection = { enabled = false },
  diff = { cmd = "terminal_git" },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})

-- Load user modules
require("user.options")
require("user.mappings")
require("user.autocmds")
require("user.ui")
