return {
    'Julian/lean.nvim',
    lazy = false,
    dependencies = { 'nvim-lua/plenary.nvim' },
    init = function()
        -- Lean 4 support (infoview, LSP via `lake serve`). Options: https://github.com/Julian/lean.nvim/wiki
        -- Needs Lean installed through elan: https://lean-lang.org/install/
        vim.g.lean_config = {
          mappings = true, -- <LocalLeader> mappings, e.g. \i toggles the infoview
        }
    end,
}
