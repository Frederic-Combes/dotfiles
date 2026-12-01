return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup({
        PATH = "append",
        ui = {
          keymaps = {
            toggle_package_expand = "<tab>",
            install_package = "f",
            toggle_help = "?",
          }
        }
      })
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",
          "clangd",
          "pyright",
          "ruff",
          "ts_ls",
          "biome",
        },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = { 'saghen/blink.cmp' },
    config = function()
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities = require("blink.cmp").get_lsp_capabilities(capabilities)

      local base = { capabilities = capabilities }

      local lua_ls = {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = {
              library = vim.api.nvim_get_runtime_file("", true)
            },
            telemetry = { enable = false }
          }

        }
      }

      local pyright = {
        settings = {
          python = {
            analysis = {
              typeCheckingMode = "off",
              exclude = { "build/", "**/__pycache__", ".git" },
            },
          },
        },
      }

      local biome = {
        -- NOTE: biome root is not the repo root but where the config files are
        root_dir = function(bufnr, on_dir)
          local filename = vim.api.nvim_buf_get_name(bufnr)
          local config_files = require("lspconfig.util")
              .insert_package_json({ "biome.json", "biome.jsonc" }, "biomejs", filename)
          local config = vim.fs.find(config_files, {
            path = filename,
            upward = true,
            type = "file",
            limit = 1,
          })[1]
          if config then on_dir(vim.fs.dirname(config)) end
        end,
      }

      local ts_ls = {
        -- Formatting for web filetypes belongs to biome or prettier, never ts_ls.
        on_init = function(client)
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end,
      }

      vim.lsp.config["lua_ls"] = vim.tbl_extend('force', base, lua_ls)
      vim.lsp.config["clangd"] = base
      vim.lsp.config["pyright"] = vim.tbl_extend('force', base, pyright)
      vim.lsp.config["ruff"] = base
      vim.lsp.config["glsl_analyzer"] = base
      vim.lsp.config["ts_ls"] = vim.tbl_extend('force', base, ts_ls)
      vim.lsp.config["biome"] = vim.tbl_extend('force', base, biome)

      vim.lsp.enable("lua_ls")
      vim.lsp.enable("clangd")
      vim.lsp.enable("pyright")
      vim.lsp.enable("ruff")
      vim.lsp.enable("glsl_analyzer")
      vim.lsp.enable("ts_ls")
      vim.lsp.enable("biome")
    end,
  },
  {
    "mrcjkb/rustaceanvim",
    tag = "v8.0.5",
    lazy = false,
    ft = { "rust" },
    init = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()
      vim.g.rustaceanvim = {
        server = {
          capabilities = capabilities,
          settings = {
            ["rust-analyzer"] = {
              checkOnSave = true,
              check = { command = "clippy" },
              cargo = { buildScripts = { enable = true } },
              procMacro = { enable = true },
            }
          }
        }
      }
    end,
  },
  {
    "tpope/vim-commentary"
  }
}
