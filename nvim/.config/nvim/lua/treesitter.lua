require("nvim-treesitter").install({
   "python",
   "scss",
   "html",
   "css",
   "javascript",
   "typescript",
   "tsx",
   "json",
   "bash",
   "fish",
   "lua",
})

require("nvim-treesitter").install(parsers) -- skips ones already installed
