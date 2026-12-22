return {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    lazy = false,
    dependencies = {
        'nvim-lua/plenary.nvim',
        'MunifTanjim/nui.nvim',
        'nvim-tree/nvim-web-devicons',
    },
    config = function()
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
    end,
}
