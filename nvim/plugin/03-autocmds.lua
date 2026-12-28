-- AUTOCOMMANDS (EVENT HANDLERS)
-- See `:h lua-guide-autocommands`, `:h autocmd`, `:h nvim_create_autocmd()`
local api = vim.api
local autocmd = api.nvim_create_autocmd
local highlight_group = api.nvim_create_augroup("LspReferenceHighlight", { clear = true })
local config_augroup = api.nvim_create_augroup("Config", { clear = true })

-- Sync clipboard between OS and Neovim. Schedule the setting after `UIEnter` because it can
-- increase startup-time. Remove this option if you want your OS clipboard to remain independent.
autocmd("UIEnter", {
   callback = function()
      vim.o.clipboard = "unnamedplus"
   end,
})

-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h  vim.hl.hl_op()`
autocmd("TextYankPost", {
   desc = "Highlight when yanking (copying) text",
   callback = function()
      vim.hl.hl_op()
   end,
})

-- Automatically change working directory to the directory of the opened file on startup
api.nvim_create_autocmd("VimEnter", {
   callback = function()
      -- Only change cwd on startup when opening a file/directory
      if vim.fn.argc() > 0 then
         vim.cmd("silent! lcd %:p:h")
      end
   end,
})

autocmd("FileType", {
   desc = "Disable automatic comment insertion on new lines.",
   group = vim.api.nvim_create_augroup("AutoNoAutoComment", { clear = true }),
   callback = function()
      vim.opt_local.formatoptions:remove({ "c", "r", "o" })
   end,
})

-- show cursorline only in active window
autocmd({ "WinEnter", "BufEnter" }, {
   group = api.nvim_create_augroup("active_cursorline", { clear = true }),
   callback = function()
      vim.opt_local.cursorline = true
   end,
})

-- hide cursorline in inactive windows
autocmd({ "WinLeave", "BufLeave" }, {
   group = "active_cursorline",
   callback = function()
      vim.opt_local.cursorline = false
   end,
})

autocmd("VimResized", {
   desc = "Resize splits when the terminal emulator window is resized.",
   group = vim.api.nvim_create_augroup("EqualizeSplits", { clear = true }),
   callback = function()
      local current_tab = vim.api.nvim_get_current_tabpage()

      vim.cmd("tabdo wincmd =")
      vim.api.nvim_set_current_tabpage(current_tab)
   end,
})

autocmd("FileType", {
   pattern = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
   callback = function()
      vim.opt_local.tabstop = 4
      vim.opt_local.shiftwidth = 4
      vim.opt_local.expandtab = false -- Ensure we use real tabs, not spaces
   end,
})

autocmd("FileType", {
   pattern = "*",
   callback = function()
      if pcall(vim.treesitter.start) then
         -- Indent expérimental
         -- vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
         -- Folds
         vim.wo[0][0].foldmethod = "expr"
         vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      end
   end,
})

-- Close certain filetypes with q
-- Note: 'man' is excluded because Neovim has built-in q handling for man pages
autocmd("FileType", {
   group = config_augroup,
   pattern = {
      "checkhealth",
      "git",
      "gitsigns-blame",
      "help",
      "lspinfo",
      "notify",
      "qf",
      "startuptime",
   },
   callback = function(event)
      vim.bo[event.buf].buflisted = false
      vim.keymap.set("n", "q", function()
         local ok = pcall(vim.cmd.bdelete, { bang = true })
         if not ok then
            vim.cmd.quit()
         end
      end, { buffer = event.buf, silent = true, desc = "Close buffer" })
   end,
})

autocmd("FileType", {
   pattern = "msg",
   callback = function()
      local ui2 = require("vim._core.ui2")
      local win = ui2.wins and ui2.wins.msg
      if win and vim.api.nvim_win_is_valid(win) then
         vim.api.nvim_set_option_value(
            "winhighlight",
            "Normal:NormalFloat,FloatBorder:FloatBorder",
            { scope = "local", win = win }
         )
      end
   end,
})

autocmd("BufReadPost", {
   desc = "Block changes to read-only buffers.",
   group = vim.api.nvim_create_augroup("BlockReadOnly", { clear = true }),
   callback = function()
      local readonly = vim.api.nvim_get_option_value("readonly", { scope = "local" })
      vim.api.nvim_set_option_value("modifiable", not readonly, { scope = "local" })
   end,
})

-- restore cursor to file position in previous editing session
autocmd("BufReadPost", {
   desc = "Restore cursor to file position in previous editing session.",
   pattern = "*",
   callback = function(args)
      if vim.bo.buftype ~= "" then
         return
      end

      local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
      local line_count = vim.api.nvim_buf_line_count(args.buf)

      if
         mark[1] > 1
         and mark[1] <= line_count
         and not vim.tbl_contains({ "commit", "gitrebase", "xxd", "diff" }, vim.bo.filetype)
      then
         vim.cmd('normal! g`"zz')
      end
   end,
})

autocmd("BufEnter", {
   desc = "Set winfixbuf for quickfix buffers.",
   group = vim.api.nvim_create_augroup("QuickfixWinFixBuf", { clear = true }),
   callback = function()
      if vim.list_contains({ "qf" }, vim.bo.filetype) then
         vim.opt_local.winfixbuf = true
      end
   end,
})

-- show dashboard when no open buffers
autocmd("BufDelete", {
   callback = function()
      local bufs = vim.t.bufs
      if #bufs == 1 and vim.api.nvim_buf_get_name(bufs[1]) == "" then
         vim.cmd("Nvdash")
      end
   end,
})

-- syntax highlighting for dotenv files
autocmd("BufRead", {
   group = vim.api.nvim_create_augroup("dotenv_ft", { clear = true }),
   pattern = { ".env", ".env.*" },
   callback = function()
      vim.bo.filetype = "dosini"
   end,
})

-- exclude terminal buffers from oldfiles
autocmd("TermOpen", {
   callback = function()
      vim.opt_local.buflisted = false
   end,
})

-- Disable persistent undo for sensitive files
---@type string[]
local sensitive_patterns = {
   -- Temp directories
   "/tmp/*",
   "/private/tmp/*", -- macOS
   "$TMPDIR/*",
   "/var/tmp/*",

   -- Environment files
   ".env",
   ".env.*",
   "*.env",
   "*/.env",
   "*/.env.*",

   -- SSH and GPG
   "*/.ssh/*",
   "*/.gnupg/*",

   -- Credentials and keys
   "*_rsa",
   "*_ed25519",
   "*_ecdsa",
   "*_dsa",
   "*.pem",
   "*.key",
   "*.p12",
   "*.pfx",
   "*.crt",
   "*.cer",
}

autocmd({ "BufReadPost", "BufNewFile" }, {
   group = vim.api.nvim_create_augroup("NoUndoSensitive", { clear = true }),
   pattern = sensitive_patterns,
   desc = "Disable undofile for sensitive paths.",
   callback = function()
      vim.bo.undofile = false
   end,
})

-- markdown-preview
autocmd("PackChanged", {
   callback = function(ev)
      local data = ev.data
      if data.spec.name == "markdown-preview.nvim" and data.kind ~= "delete" then
         local cmd = vim.fn.has("win32") == 1 and { "cmd.exe", "/c", "install.cmd" } or { "./install.sh" }
         vim.system(cmd, { cwd = data.path .. "/app" }):wait()
      end
   end,
})

-- treesitter
vim.api.nvim_create_autocmd("FileType", {
   group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
   callback = function(ev)
      -- does nothing if there's no parser for this filetype
      if pcall(vim.treesitter.start, ev.buf) then
         vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
   end,
})

-- native autocomplete
-- vim.api.nvim_create_autocmd("LspAttach", {
--    callback = function(ev)
--       vim.lsp.completion.enable(true, ev.data.client_id, ev.buf)
--    end,
-- })
