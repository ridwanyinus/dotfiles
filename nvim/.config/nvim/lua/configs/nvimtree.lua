return {
   reload_on_bufenter = true,
   sync_root_with_cwd = true,
   hijack_directories = { enable = false },
   actions = {
      open_file = {
         resize_window = false,
         window_picker = { enable = false },
      },
   },
   update_focused_file = { enable = true },
   filters = { git_ignored = false },
   view = {
      signcolumn = "no",
      centralize_selection = true,
      float = {
         enable = true,
         quit_on_focus_loss = false,
         open_win_config = function()
            return {
               relative = "editor",
               border = "rounded",
               row = 0,
               col = vim.o.columns,
               width = 25,
               height = vim.o.lines - 4,
            }
         end,
      },
   },
   renderer = { highlight_git = "name", root_folder_label = false, indent_markers = { enable = true } },
}
