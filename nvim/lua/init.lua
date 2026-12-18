-- ═════════════════════════════════════════════════════════════════════════════════
-- AstroNvim user configuration — Moonlit pastel theme (matches Sway / Noctalia)
-- ═════════════════════════════════════════════════════════════════════════════════

return {
  colorscheme = "catppuccin-mocha",

  ui = {
    statusline = {
      separator_style = "round",
    },
    bufferline = {
      separator_style = "thin",
    },
    notifications = {
      enable = true,
    },
  },

  -- LSP servers and per-server configuration (consumed by astrolsp)
  lsp = {
    servers = {
      -- Python (also covers Ren'Py — Ren'Py is Python-based)
      "pyright",
      -- JavaScript / TypeScript
      "ts_ls",
      -- Go
      "gopls",
      -- C / C++
      "clangd",
    },
    config = {
      -- Pyright — Python + Ren'Py
      pyright = {
        settings = {
          pyright = {
            disableLanguageServices = false,
            disableOrganizeImports = false,
          },
          python = {
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
            },
          },
        },
        filetypes = { "python", "renpy" },
      },

      -- TypeScript / JavaScript
      ts_ls = {
        settings = {
          typescript = {
            inlayHints = {
              includeInlayParameterNameHints = "all",
              includeInlayParameterNameHintsWhenArgumentMatchesName = false,
              includeInlayFunctionParameterTypeHints = true,
              includeInlayVariableTypeHints = true,
              includeInlayPropertyDeclarationTypeHints = true,
              includeInlayFunctionLikeReturnTypeHints = true,
              includeInlayEnumMemberValueHints = true,
            },
          },
          javascript = {
            inlayHints = {
              includeInlayParameterNameHints = "all",
              includeInlayParameterNameHintsWhenArgumentMatchesName = false,
              includeInlayFunctionParameterTypeHints = true,
              includeInlayVariableTypeHints = true,
              includeInlayPropertyDeclarationTypeHints = true,
              includeInlayFunctionLikeReturnTypeHints = true,
              includeInlayEnumMemberValueHints = true,
            },
          },
        },
      },

      -- Go
      gopls = {
        settings = {
          gopls = {
            gofumpt = true,
            codelenses = {
              gc_details = false,
              generate = true,
              regenerate_cgo = true,
              run_govulncheck = true,
              test = true,
              tidy = true,
              upgrade_dependency = true,
              vendor = true,
            },
            hints = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              compositeLiteralTypes = true,
              constantValues = true,
              functionTypeParameters = true,
              parameterNames = true,
              rangeVariableTypes = true,
            },
            analyses = {
              fieldalignment = true,
              nilness = true,
              shadow = true,
              unusedparams = true,
              unusedwrite = true,
              useany = true,
            },
            usePlaceholders = true,
            completeUnimported = true,
            staticcheck = true,
          },
        },
      },

      -- Clangd — C / C++
      clangd = {
        cmd = { "clangd", "--background-index", "--clang-tidy", "--completion-style=detailed" },
        filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
        root_dir = function(fname)
          return vim.fs.root(fname, {
            ".clangd",
            ".clang-tidy",
            ".clang-format",
            "compile_commands.json",
            "compile_flags.txt",
            "configure.ac",
            ".git",
          })
        end,
        capabilities = {
          offsetEncoding = { "utf-16" },
        },
      },
    },
  },

  -- User modules to load after AstroNvim setup
  lua = {
    user = {
      "options",
      "mappings",
      "autocmds",
      "ui",
      "lsp",
    },
  },
}
