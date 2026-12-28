local o = vim.o
local opt = vim.opt
local g = vim.g
-- OPTIONS
o.number = true -- Show line numbers in a column.

-- If performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s). See `:h 'confirm'`
o.confirm = true

-- o.autocomplete = true
-- o.complete = "o,.,w,b" -- LSP, this buffer, other windows, other buffers
-- o.completeopt = "menu,menuone,noselect,popup"

-- DISPLAY
o.laststatus = 3
o.showmode = false
o.splitkeep = "screen"
o.relativenumber = true
o.number = true
o.wrap = true
o.linebreak = true
o.scrolloff = 8
o.signcolumn = "yes:1"
o.sidescrolloff = 8
o.tabstop = 4
o.shiftwidth = 4
o.expandtab = false
o.list = false
-- opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

o.termguicolors = true
o.background = "dark"
o.title = true
o.winborder = "rounded"
o.pumborder = "rounded"
o.cmdheight = 0
o.cursorlineopt = "both"
o.cursorline = true
opt.shortmess:append("sI") -- disable nvim intro
o.shortmess = table.concat({ -- Use abbreviations and short messages in command menu line.
   "f", -- Use "(3 of 5)" instead of "(file 3 of 5)".
   "i", -- Use "[noeol]" instead of "[Incomplete last line]".
   "l", -- Use "999L, 888C" instead of "999 lines, 888 characters".
   "m", -- Use "[+]" instead of "[Modified]".
   "n", -- Use "[New]" instead of "[New File]".
   "r", -- Use "[RO]" instead of "[readonly]".
   "w", -- Use "[w]", "[a]" instead of "written", "appended".
   "x", -- Use "[dos]", "[unix]", "[mac]" instead of "[dos format]", "[unix format]", "[mac format]".
   "o", -- Overwrite message for writing a file with subsequent message.
   "O", -- Message for reading a file overwrites any previous message.
   "s", -- Disable "search hit BOTTOM, continuing at TOP" such messages.
   "t", -- Truncate file message at the start if it is too long.
   "T", -- Truncate other messages in the middle if they are too long.
   "I", -- Don't give the :intro message when starting.
   "c", -- Don't give ins-completion-menu messages.
   "F", -- Don't give the file info when editing a file.
   -- "W", -- Don't give "written" or "[w]" when writing a file.
})

-- ENCODING
vim.scriptencoding = "utf-8"
o.encoding = "utf-8"

-- SEARCH
o.ignorecase = true
o.smartcase = true

-- BACKUP
o.swapfile = false

-- EDITING
o.backspace = "start,eol,indent"
o.keywordprg = ":help"
vim.opt.iskeyword:append("-")

-- FOLDING
vim.o.foldenable = true
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldtext = ""
vim.o.fillchars = "foldclose:󰅂,foldopen:󰅀"
vim.o.foldlevelstart = 99
vim.wo.foldcolumn = "1"

-- Fill chars
vim.opt.fillchars = {
   fold = " ",
   foldopen = " ",
   foldclose = "▸",
   foldinner = " ",
   foldsep = " ",
   eob = " ",
}

vim.opt.inccommand = "split"
vim.opt.splitright = true -- New vertical splits open to the right
vim.opt.splitbelow = true -- New horizontal splits open below

-- o.mouse = "a"
-- o.shell = "fish"
o.autoread = true

-- Increase oldfiles history
vim.opt.shada = { "'500", "<50", "s10", "h" }

-- Command-line completion
o.wildmenu = true
o.wildmode = "longest:full,full"
vim.opt.wildignore:append({ "*.o", "*.obj", "*.pyc", "*.class", "*.jar" })

vim.cmd([[
  highlight LineNr ctermfg=grey guifg=#aaaaaa
  highlight CursorLineNr ctermfg=white guifg=white gui=bold cterm=bold
]])

-- interval for writing swap file to disk, also used by gitsigns
o.updatetime = 250

-- go to previous/next line with h,l,left arrow and right arrow
-- when cursor reaches end/beginning of line
opt.whichwrap:append("<>[]hl")

-- disable some default providers
g.loaded_node_provider = 0
g.loaded_python3_provider = 0
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0
