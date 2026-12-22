return {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
        -- nvim-treesitter `main` branch: it only installs parsers; highlighting and
        -- indent are switched on per filetype below.
        require('nvim-treesitter').install({ 'rust', 'toml', 'python', 'lua', 'markdown', 'cpp', 'c' })

        vim.api.nvim_create_autocmd('FileType', {
            callback = function(args)
                local lang = vim.treesitter.language.get_lang(args.match)
                if not lang or not vim.treesitter.language.add(lang) then
                    return
                end
                vim.treesitter.start(args.buf, lang)
                vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end,
        })
    end,
}
