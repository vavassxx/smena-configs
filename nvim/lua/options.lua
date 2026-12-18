local opt = vim.opt

-- ── Appearance ────────────────────────────────────────────────────────────────
opt.termguicolors = true
opt.background = "dark"
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.colorcolumn = "80"
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

-- ── Transparency (match foot alpha=0.88) ──────────────────────────────────────
opt.winblend = 10
opt.pumblend = 15
opt.conceallevel = 2

-- ── Editing ───────────────────────────────────────────────────────────────────
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true
opt.autoindent = true
opt.linebreak = true
opt.breakindent = true
opt.undofile = true
opt.undodir = vim.fn.stdpath("data") .. "/undo"

-- ── Search ────────────────────────────────────────────────────────────────────
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

-- ── Performance / UX ──────────────────────────────────────────────────────────
opt.updatetime = 250
opt.timeoutlen = 300
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.inccommand = "nosplit"
opt.virtualedit = "block"
opt.completeopt = "menu,menuone,noselect"
opt.spelllang = { "en", "ru" }

-- ── Window splitting ──────────────────────────────────────────────────────────
opt.splitbelow = true
opt.splitright = true

-- ── Folding ───────────────────────────────────────────────────────────────────
opt.foldmethod = "expr"
opt.foldexpr = "nvim_treesitter#foldexpr()"
opt.foldenable = false
opt.foldlevel = 99
