local create_cmd = vim.api.nvim_create_user_command

create_cmd("KebabToCamel", [[s/\([a-zA-Z]\)\(-\)\([a-zA-Z]\)/\1\u\3/g]], { desc = "Line: kebab to camel" })
create_cmd("RefactorNumbers", [[s/\d\+/number/g]], { desc = "Line: digits to 'number'" })
create_cmd("RefactorStrings", [[s/"[^"]*"/string/g]], { desc = "Line: quotes to 'string'" })
create_cmd("RefactorBooleans", [[s/\v<(true|false)>/boolean/g]], { desc = "Line: bools to 'boolean'" })

create_cmd("ReplaceAll", function(opts)
   local word = vim.fn.expand("<cword>")
   if word == "" then
      return
   end
   local new = vim.fn.escape(opts.args, [[/\&~]])
   vim.cmd(string.format([[%%s/\<%s\>/%s/gc]], word, new))
end, { nargs = 1, desc = "File: replace word under cursor" })
create_cmd("FoldTag", "normal! zc", {})
create_cmd("FoldBlock", "normal! zc", {})

create_cmd("Diagnostics", function()
   vim.diagnostic.open_float()
end, {})

create_cmd("ToggleInlayHints", function()
   vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
end, { desc = "Toggle inlay hints" })

create_cmd("CloseAllBuffers", function()
   for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(buf) then
         local is_terminal = vim.api.nvim_buf_get_name(buf):match("^term://") ~= nil
         pcall(vim.api.nvim_buf_delete, buf, { force = is_terminal })
      end
   end
end, { desc = "Close all buffers" })
create_cmd("CloseOtherBuffers", function()
   local current = vim.api.nvim_get_current_buf()
   for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if buf ~= current and vim.api.nvim_buf_is_loaded(buf) then
         local bufname = vim.api.nvim_buf_get_name(buf)
         local is_terminal = bufname:match("^term://") ~= nil

         pcall(vim.api.nvim_buf_delete, buf, { force = is_terminal })
      end
   end
end, {})

create_cmd("TabOpen", function()
   vim.ui.input({ prompt = "File to open in new tab: ", completion = "file" }, function(input)
      if input and input ~= "" then
         vim.cmd("tabnew " .. input)
      end
   end)
end, { desc = "Open a file in a new tab using UI input" })

create_cmd("TabDup", function()
   local current_file = vim.fn.expand("%:p")
   if current_file ~= "" then
      vim.cmd("tabnew " .. current_file)
   else
      vim.cmd("tabnew")
   end
end, { desc = "Duplicate current buffer in a new tab" })

create_cmd("GoToCommand", function()
   require("fzf-lua").commands()
end, {})
create_cmd("GoToFile", function()
   require("fzf-lua").files({
      tiebreakers = { "frecency", "index" },
   })
end, {})
create_cmd("GoToSymbol", function()
   require("fzf-lua").lsp_document_symbols()
end, {})
create_cmd("Grep", function()
   require("fzf-lua").live_grep()
end, {})
create_cmd("SmartGoTo", function()
   require("fzf-lua").lsp_definitions()
end, {})
