-- ═════════════════════════════════════════════════════════════════════════════════
-- LSP keymaps (servers configured via lsp key in user/init.lua)
-- ═════════════════════════════════════════════════════════════════════════════════

local astrolsp = require("astrolsp")

astrolsp.mappings = {
  n = {
    ["<leader>l"] = {
      name = "LSP",
      d = { vim.diagnostic.open_float, "Line diagnostics" },
      D = { vim.diagnostic.set_loclist, "Document diagnostics" },
      r = { vim.lsp.buf.rename, "Rename" },
      a = { vim.lsp.buf.code_action, "Code action" },
      i = { vim.lsp.buf.hover, "Hover info" },
      f = { vim.lsp.buf.format, "Format" },
      s = { vim.lsp.buf.signature_help, "Signature help" },
      R = { vim.lsp.buf.references, "References" },
    },
    ["gd"] = { vim.lsp.buf.definition, "Go to definition" },
    ["gD"] = { vim.lsp.buf.declaration, "Go to declaration" },
    ["gi"] = { vim.lsp.buf.implementation, "Go to implementation" },
    ["gr"] = { vim.lsp.buf.references, "Go to references" },
    ["K"] = { vim.lsp.buf.hover, "Hover" },
  },
}
