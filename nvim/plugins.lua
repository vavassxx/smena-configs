-- ═════════════════════════════════════════════════════════════════════════════════
-- Additional plugins (community + custom)
-- Moonlit pastel setup for Neovim / AstroNvim
-- ═════════════════════════════════════════════════════════════════════════════════

local function opts(desc)
  return { desc = desc }
end

return {

  -- ── AstroLSP — configure LSP servers ────────────────────────────────────────
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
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
  },

  -- ── Catppuccin theme (Moonlit pastel base) ─────────────────────────────────
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
  },

  -- ── Extra UI / visual plugins ─────────────────────────────────────────────
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },
      },
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
        lsp_doc_border = true,
      },
    },
  },
  {
    "rcarriga/nvim-notify",
    opts = {
      background_colormap = {
        ["ERROR"] = "#f7768e",
        ["WARN"] = "#e0af68",
        ["INFO"] = "#7dcfff",
        ["DEBUG"] = "#7982a9",
        ["TRACE"] = "#bb9af7",
      },
      render = "compact",
      stages = "slide",
      timeout = 3000,
      top_down = false,
    },
  },

  -- ── Indentation guides ────────────────────────────────────────────────────
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {
      indent = { char = "│", highlight = { "IblIndent" } },
      scope = { enabled = true, show_start = true, show_end = true },
      exclude = {
        filetypes = { "help", "alpha", "dashboard", "neo-tree", "Trouble", "lazy" },
      },
    },
    config = function(_, opts)
      local highlight = {
        "CursorColumn",
        "Whitespace",
      }
      vim.api.nvim_set_hl(0, "IblIndent", { fg = "#2a2f45" })
      require("ibl").setup(opts)
    end,
  },

  -- ── Rainbow delimiters ────────────────────────────────────────────────────
  {
    "HiPhish/rainbow-delimiters.nvim",
    config = function()
      local rainbow_delimiters = require("rainbow-delimiters")
      vim.g.rainbow_delimiters = {
        strategy = {
          [""] = rainbow_delimiters.strategy["global"],
          vim = rainbow_delimiters.strategy["local"],
        },
        query = {
          [""] = "rainbow-delimiters",
          lua = "rainbow-blocks",
        },
        priority = {
          [""] = 110,
          lua = 210,
        },
        highlight = {
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
        },
      }
    end,
  },

  -- ── Auto-save ─────────────────────────────────────────────────────────────
  {
    "pocco81/auto-save.nvim",
    config = function()
      require("auto-save").setup({
        trigger_events = { "InsertLeave", "TextChanged" },
        condition = function(buf)
          local fn = vim.fn
          local utils = require("auto-save.utils.data")
          if
            fn.getbufvar(buf, "&modifiable") == 1
            and utils.not_in(fn.getbufvar(buf, "&filetype"), {})
          then
            return true
          end
          return false
        end,
        write_all_buffers = false,
        lock_on_modify = true,
        debounce_delay = 1000,
        execution_message = {
          message = function()
            return ("AutoSave: saved at " .. vim.fn.strftime("%H:%M:%S"))
          end,
          dim = 0.18,
          cleaning_interval = 1250,
        },
      })
    end,
  },

  -- ── Which-key (keybinding hints) ──────────────────────────────────────────
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      delay = 200,
      plugins = { marks = true, registers = true, spelling = true },
      win = {
        border = "rounded",
        title = false,
        title_pos = "center",
        zindex = 100,
      },
      layout = {
        height = { min = 4, max = 25 },
        width = { min = 20, max = 50 },
        spacing = 4,
        align = "center",
      },
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)
      -- Register key groups
      wk.add({
        { "<leader>f", group = "file / find" },
        { "<leader>g", group = "git" },
        { "<leader>l", group = "lsp" },
        { "<leader>t", group = "terminal / toggle" },
        { "<leader>w", group = "window / workspace" },
      })
    end,
  },

  -- ── Neogit (git UI) ──────────────────────────────────────────────────────
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
      "nvim-telescope/telescope.nvim",
    },
    config = true,
    keys = {
      { "<leader>gs", "<cmd>Neogit<cr>", desc = "Neogit status" },
    },
  },

  -- ── Diffview ──────────────────────────────────────────────────────────────
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diffview open" },
    },
    config = true,
  },

  -- ── Harpoon (quick file navigation) ───────────────────────────────────────
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local harpoon = require("harpoon")
      harpoon:setup({})
      vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end, opts("Harpoon add file"))
      vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, opts("Harpoon menu"))
      vim.keymap.set("n", "<C-h>", function() harpoon:list():select(1) end, opts("Harpoon file 1"))
      vim.keymap.set("n", "<C-t>", function() harpoon:list():select(2) end, opts("Harpoon file 2"))
      vim.keymap.set("n", "<C-n>", function() harpoon:list():select(3) end, opts("Harpoon file 3"))
      vim.keymap.set("n", "<C-s>", function() harpoon:list():select(4) end, opts("Harpoon file 4"))
    end,
  },

  -- ── Comment ───────────────────────────────────────────────────────────────
  {
    "numToStr/Comment.nvim",
    opts = {},
    keys = {
      { "<leader>/", "<cmd>lua require('Comment.api').toggle.linewise.current()<cr>", desc = "Toggle comment" },
    },
  },

  -- ── Lazygit (terminal git UI) ─────────────────────────────────────────────
  {
    "kdheepak/lazygit.nvim",
    cmd = { "LazyGit", "LazyGitConfig", "LazyGitCurrentFile", "LazyGitFilter", "LazyGitFilterCurrentFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "Lazygit" },
    },
  },

}
