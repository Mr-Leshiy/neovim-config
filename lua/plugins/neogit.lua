-- Loaded on first use of :Neogit or <leader>gg.
return {
    'NeogitOrg/neogit',
    dependencies = {
        'nvim-lua/plenary.nvim',
        'esmuellert/codediff.nvim',
        'm00qek/baleia.nvim',
        'nvim-telescope/telescope.nvim',
    },
    cmd = 'Neogit',
    keys = {
        { '<leader>gg', '<cmd>Neogit<cr>', desc = 'Show Neogit UI' },
    },
}
