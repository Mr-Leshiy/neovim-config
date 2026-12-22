return {
    'neovim/nvim-lspconfig',
    lazy = false,
    config = function()
        -- nvim-lspconfig only provides server configs (lsp/*.lua); Neovim's built-in
        -- vim.lsp.config / vim.lsp.enable do the rest.
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(event)
                local opts = { buffer = event.buf }
                vim.keymap.set("n", "gd",        vim.lsp.buf.definition,  opts)
                vim.keymap.set("n", "K",         vim.lsp.buf.hover,       opts)
                vim.keymap.set("n", "gr",        vim.lsp.buf.references,  opts)
                vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename,      opts)
                vim.keymap.set("n", "<space>ca", vim.lsp.buf.code_action, opts)
            end
        })

        vim.lsp.config("clangd", {
            cmd = { "clangd", "--background-index", "--clang-tidy" },
            filetypes = { "c", "cpp" },
        })

        vim.lsp.enable({ "rust_analyzer", "mojo", "clangd" })
    end,
}
