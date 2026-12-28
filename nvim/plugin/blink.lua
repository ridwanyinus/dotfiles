-- plugin/blink.lua
local cmp = require("blink.cmp")
cmp.build():pwait()

cmp.setup({
   keymap = { preset = "default", ["<CR>"] = { "accept", "fallback" } },
   cmdline = { enabled = false },
   completion = {
      documentation = { auto_show = true, window = { border = "single" } },
   },
   signature = { enabled = true, window = { border = "single" } },
   sources = { default = { "lsp", "path", "snippets", "buffer" } },
   fuzzy = { implementation = "rust" },
})
