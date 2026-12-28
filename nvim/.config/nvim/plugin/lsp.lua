-- LSP
-- Configs for individual servers live in lsp/<name>.lua and are picked up
-- automatically from the runtimepath. See `:h lsp-config`.

-- Enable LSP configs defined in lsp/<name>.lua
local servers = {
   "lua_ls",
   "jsonls",
   "yamlls",
   "tailwindcss",
   "emmet_language_server",
   "pyright",
}

for _, server in ipairs(servers) do
   vim.lsp.enable(server)
end
