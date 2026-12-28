local map = vim.keymap.set
-- local bufnr = vim.api.nvim_get_current_buf()

-- COMMAND MODE & BASIC EDITING
map("n", ";", ":", { desc = "cmd enter mode" })
map("n", ":", ";", { desc = "cmd repeat f/t jump" })
map("i", "jk", "<ESC>", { desc = "edit exit insert mode" })
map("n", "Y", "yy", { desc = "edit yank entire line" })
map("n", "J", "mzJ`z", { desc = "edit join lines (preserve cursor)" })
map("n", "gs", "a<CR><Esc>k$", { desc = "edit split line below" })
map("n", "<Esc>", "<cmd>nohlsearch<CR><cmd>echo ''<CR>")
-- SELECTION & SAVING
map({ "n", "v" }, "<C-a>", "<Esc>gg0vG$", { desc = "edit select all" })

-- LINE/SELECTION MOVEMENT
map("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "edit move line down" })
map("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "edit move line up" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "edit move selection down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "edit move selection up" })

map("i", "<C-b>", "<ESC>^i", { desc = "move beginning of line" })
map("i", "<C-e>", "<End>", { desc = "move end of line" })
map("i", "<C-h>", "<Left>", { desc = "move left" })
map("i", "<C-l>", "<Right>", { desc = "move right" })
map("i", "<C-j>", "<Down>", { desc = "move down" })
map("i", "<C-k>", "<Up>", { desc = "move up" })
map("i", "<C-e>", "<C-g>u<C-o>$", { desc = "cursor line end" })
map("i", "<M-b>", "<C-g>u<C-o>b", { desc = "cursor word back" })
map("i", "<M-d>", "<C-g>u<C-o>dw", { desc = "delete word forward" })

-- CUSTOM EDITING OPERATIONS
map("n", "yc", "yy<cmd>normal gcc<CR>p", { noremap = true, desc = "edit duplicate + comment" })
map("n", "<BS>", "X", { desc = "edit backspace delete" })
map("n", "cc", '"_cc', { desc = "edit change line (no yank)" })
map("n", "<leader>c", '"_c', { noremap = true, desc = "edit change (no yank)" })
map("n", "<leader>d", '"_d', { noremap = true, desc = "edit delete (no yank)" })

-- NAVIGATION SHORTCUTS
map({ "n", "v" }, "gh", "_", { noremap = true, desc = "cursor line start" })
map({ "n", "v" }, "gl", "$", { noremap = true, desc = "cursor line end" })

-- SCROLLING & CENTERING
map("n", "<C-d>", "<C-d>zz", { desc = "scroll half down + center", silent = true })
map("n", "<C-u>", "<C-u>zz", { desc = "scroll half up + center", silent = true })
map("n", "<C-f>", "<C-f>zz", { desc = "scroll page down + center", silent = true })
map("n", "<C-b>", "<C-b>zz", { desc = "scroll page up + center", silent = true })
map("n", "G", "Gzz", { noremap = true, desc = "cursor goto bottom + center" })
map("n", "n", "nzzzv", { noremap = true, desc = "search next + center" })
map("n", "g*", "g*zz", { noremap = true, desc = "search word partial + center" })
map("n", "g#", "g#zz", { noremap = true, desc = "search word partial back + center" })

-- Tab Management
map("n", "<C-W>C", function()
   vim.cmd(string.rep("tabclose|", vim.v.count1))
end, { desc = "tab close (supports count)" })
map("n", "<leader>tn", ":tabnew<CR>", { desc = "tab new" })
map("n", "tx", ":tabclose<Return>", { desc = "tab close current" })

map("t", "<Esc>", "<C-\\><C-n>", { desc = "terminal exit mode" })

-- SEARCH OPERATIONS
map("n", "/", "ms/", { desc = "search forward" })
map("n", "?", "ms?", { desc = "search backward" })
map("n", "*", "ms*`s", { desc = "search word forward" })
map("n", "#", "ms#`s", { desc = "search word backward" })

-- SEARCH & REPLACE
map("v", "R", '"hy:.,$s/<C-r>h//gc<left><left><left>', { desc = "search replace selection" })

-- FZF-LUA
map("n", "<leader>ff", function()
   require("fzf-lua").files({
      cmd = "fd --type f --exclude node_modules --exclude .next --exclude .git",
   })
end, { desc = "file find" })

map("n", "<leader>fd", function()
   require("custom.utils").fzf_focus_nvimtree()
end, { desc = "Find directories" })

map("n", "]f", function()
   require("custom.utils").nav_dir_files(1)
end, { desc = "Next file in directory" })

map("n", "[f", function()
   require("custom.utils").nav_dir_files(-1)
end, { desc = "Previous file in directory" })

map("n", "<leader>s", "<cmd>FzfLua buffers<CR>", { desc = "buffer find" })
map("n", "<leader>sh", "<cmd>FzfLua help_tags<CR>", { desc = "help find tags" })
map("n", "<leader>sw", "<cmd>FzfLua live_grep_native<CR>", { desc = "search live grep" })
map("n", "<leader>Z", "<cmd>FzfLua grep_cword<cr>", { desc = "search word under cursor" })
map("n", "<leader>sb", "<cmd>FzfLua grep_curbuf<CR>", { desc = "search current buffer" })
map("n", "<leader>ma", "<cmd>FzfLua marks<CR>", { desc = "marks find" })
map("n", "<leader>fo", "<cmd>FzfLua oldfiles<CR>", { desc = "file find recent" })
map("n", "<leader>gt", "<cmd>FzfLua git_status<CR>", { desc = "git status" })

--LSP
map("n", "<leader>de", function()
   vim.diagnostic.open_float()
end, { desc = "lsp diagnostics show" })
map("n", "<leader>ss", "<cmd>FzfLua lsp_document_symbols<CR>", { desc = "lsp symbols" })

map("n", "<C-h>", "<C-w>h", { desc = "switch window left" })
-- map("n", "<C-l>", "<C-w>l", { desc = "switch window right" }) --use ctrl + w l
map("n", "<C-j>", "<C-w>j", { desc = "switch window down" })
map("n", "<C-k>", "<C-w>k", { desc = "switch window up" })

map("n", "<Esc>", "<cmd>noh<CR>", { desc = "general clear highlights" })

map("n", "<C-s>", "<cmd>w<CR>", { desc = "general save file" })
map("n", "<C-c>", "<cmd>%y+<CR>", { desc = "general copy whole file" })

-- Comment
map("n", "<leader>/", "gcc", { desc = "toggle comment", remap = true })
map("v", "<leader>/", "gc", { desc = "toggle comment", remap = true })

-- nvimtree
map("n", "<C-n>", "<cmd>NvimTreeToggle<CR>", { desc = "File tree" })
map("n", "<leader>e", "<cmd>NvimTreeFocus<CR>", { desc = "nvimtree focus window" })

map("n", "<Tab>", function()
   require("nvchad.tabufline").next()
end)
map("n", "<S-Tab>", function()
   require("nvchad.tabufline").prev()
end)
map("n", "<leader>x", function()
   require("nvchad.tabufline").close_buffer()
end)
map("n", "<leader>th", function()
   require("nvchad.themes").open()
end)
