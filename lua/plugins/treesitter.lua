return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function ()
	    require('nvim-treesitter').setup {
            ensure_installed = { 'rust', 'toml', 'python', 'lua', 'markdown', 'cpp', 'c' },
            auto_install = true,
            highlight = {
                enable = true,
                additional_vim_regex_highlighting=false,
            },
            ident = { enable = true }, 
            rainbow = {
                enable = true,
                extended_mode = true,
                max_file_lines = nil,
            },
            sync_install = false,
            highlight = { enable = true },
            indent = { enable = true },
        }
    end
}
