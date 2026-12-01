return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    config = function()
      local prettier = { "prettier" }

      require("conform").setup({
        formatters_by_ft = {
          javascript = prettier,
          javascriptreact = prettier,
          typescript = prettier,
          typescriptreact = prettier,
          json = prettier,
          jsonc = prettier,
          css = prettier,
          scss = prettier,
          less = prettier,
          html = prettier,
          graphql = prettier,
          vue = prettier,
          svelte = prettier,
          astro = prettier,
          yaml = prettier,
          markdown = prettier,
        },
        -- An attached LSP formats (biome, ruff, lua_ls, rust-analyzer, clangd);
        default_format_opts = { lsp_format = "prefer" },
        format_on_save = { timeout_ms = 2000 },
        notify_no_formatters = false,
      })
    end,
  },
}
