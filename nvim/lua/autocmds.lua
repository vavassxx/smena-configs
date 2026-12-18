local api = vim.api

-- ── Highlight on yank ─────────────────────────────────────────────────────────
api.nvim_create_autocmd("TextYankPost", {
  group = api.nvim_create_augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
  end,
})

-- ── Check if file changed externally ──────────────────────────────────────────
api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  group = api.nvim_create_augroup("check_time", { clear = true }),
  command = "checktime",
})

-- ── Auto-resize splits on vim resize ─────────────────────────────────────────
api.nvim_create_autocmd("VimResized", {
  group = api.nvim_create_augroup("resize_splits", { clear = true }),
  command = "wincmd =",
})

-- ── Close some filetypes with <q> ─────────────────────────────────────────────
api.nvim_create_autocmd("FileType", {
  group = api.nvim_create_augroup("close_with_q", { clear = true }),
  pattern = {
    "qf",
    "help",
    "man",
    "notify",
    "lspinfo",
    "spectre_panel",
    "startuptime",
    "tsplayground",
    "PlenaryTestPopup",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

-- ── Wrap and spell for text files ─────────────────────────────────────────────
api.nvim_create_autocmd("FileType", {
  group = api.nvim_create_augroup("wrap_spell", { clear = true }),
  pattern = { "gitcommit", "markdown", "text", "plaintex" },
  callback = function()
    opt_local = vim.opt_local
    opt_local.wrap = true
    opt_local.spell = true
  end,
})
