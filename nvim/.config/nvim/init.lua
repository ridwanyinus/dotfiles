vim.loader.enable()
vim.g.base46_cache = vim.fn.stdpath("data") .. "/base46_cache/"
-- Set <space> as the leader key
-- See `:h mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = " "

-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Bootstrap plugins installed via vim.pack
-- See `:h vim.pack`, `:h nvim-pack`
-- These run before configuration files so plugins are available downstream.
vim.cmd("packadd! cfilter")
vim.cmd("packadd! matchit")
vim.cmd("packadd! nohlsearch")

vim.pack.add({
   "https://github.com/neovim/nvim-lspconfig",
   "https://github.com/stevearc/quicker.nvim",
   "https://github.com/lewis6991/gitsigns.nvim",
   { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
   "https://github.com/MunifTanjim/nui.nvim",
   "https://github.com/m4xshen/hardtime.nvim",
   "https://github.com/stevearc/conform.nvim",
   "https://github.com/nvim-lua/plenary.nvim",
   "https://github.com/nvim-tree/nvim-web-devicons",
   "https://github.com/nvchad/volt",
   "https://github.com/nvchad/base46",
   "https://github.com/nvchad/ui",
   "https://github.com/sammaji/markdown-preview.nvim",
   "https://github.com/rafamadriz/friendly-snippets", -- optional
   "https://github.com/saghen/blink.lib",
   "https://github.com/saghen/blink.cmp",
   "https://github.com/mason-org/mason.nvim",
   "https://github.com/windwp/nvim-ts-autotag",
   "https://github.com/tpope/vim-obsession",
   "https://github.com/nvim-mini/mini.pairs",
   "https://github.com/nvim-mini/mini.surround",
   "https://github.com/abecodes/tabout.nvim",
})

-- UI2
require("vim._core.ui2").enable({})

-- generate the highlight cache on first run
if not vim.uv.fs_stat(vim.g.base46_cache) then
   require("base46").load_all_highlights()
end

for _, file in ipairs(vim.fn.readdir(vim.g.base46_cache)) do
   dofile(vim.g.base46_cache .. file)
end

require("nvchad")
require("options")
-- require("autocmds")
require("keymaps")
