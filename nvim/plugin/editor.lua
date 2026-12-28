require("gitsigns").setup({
   current_line_blame_opts = {
      virt_text = true,
      virt_text_pos = "eol",
      delay = 500,
   },

   current_line_blame_formatter = " <author>, <author_time:%R>",
   preview_config = {
      border = "rounded", -- Options: "single", "double", "rounded", "solid", "shadow"
      style = "minimal",
      relative = "cursor",
      row = 0,
      col = 1,
   },
})
require("quicker").setup()
require("markdown-preview").setup({})
