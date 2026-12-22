return {
    'MagicDuck/grug-far.nvim',
    lazy = false,
    config = function()
        require('grug-far').setup({
          -- options, see Configuration section of grug-far's README
          -- there are no required options atm
        })
    end,
}
