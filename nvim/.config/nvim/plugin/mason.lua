require("mason").setup()

local ensure_installed = {
   "lua-language-server",
   "html-lsp",
   "css-lsp",
   "typescript-language-server",
}

local registry = require("mason-registry")

registry.refresh(function()
   for _, name in ipairs(ensure_installed) do
      local ok, pkg = pcall(registry.get_package, name)
      if ok and not pkg:is_installed() and not pkg:is_installing() then
         vim.notify("Mason: installing " .. name)
      end
   end
end)
