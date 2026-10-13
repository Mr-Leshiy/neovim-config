return {
    "neovim/nvim-lspconfig",
    commit = "v0.1.8",
    config = function()
        local lspconfig = require("lspconfig")
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(event)
                local opts = { buffer = event.bf }
                vim.keymap.set("n", "gd",         vim.lsp.buf.definition,  opts)
                vim.keymap.set("n", "K",          vim.lsp.buf.hover,       opts)
                vim.keymap.set("n", "gr",         vim.lsp.buf.references,  opts)
                vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename,      opts)
                vim.keymap.set("n", "<space>ca", vim.lsp.buf.code_action, opts)
            end
        })

        lspconfig.rust_analyzer.setup({})
        lspconfig.mojo.setup({})
        lspconfig.clangd.setup({
            cmd = { "clangd", "--background-index", "--clang-tidy" },
            filetypes = { "c", "cpp" }
        })
    end,
}
