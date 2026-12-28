vim.pack.add({
   "https://github.com/ibhagwan/fzf-lua",
   "https://github.com/nvim-tree/nvim-tree.lua",
})
require("fzf-lua").setup(require("configs.fzf"))
require("nvim-tree").setup(require("configs.nvimtree"))
