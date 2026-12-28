local biome = { "biome-check" }
local prettier = { "prettierd", "prettier", stop_after_first = true }

require("conform").setup({
   formatters_by_ft = {
      lua = { "stylua" },
      javascript = biome,
      javascriptreact = biome,
      typescript = biome,
      typescriptreact = biome,
      css = biome,
      json = biome,
      jsonc = biome,
      markdown = prettier,
      html = prettier,
      sh = { "shfmt" },
      bash = { "shfmt" },
   },
   format_on_save = {
      timeout_ms = 1000,
      lsp_format = "fallback",
   },
})
