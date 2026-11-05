require('neo-tree').setup({
  filesystem = {
    filtered_items = {
      visible = true,
    },
    follow_current_file = {
      enabled = true,
      leave_dirs_open = true, -- keep previously expanded dirs open
    },
  },
})
