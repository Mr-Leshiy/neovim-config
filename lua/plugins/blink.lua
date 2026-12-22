return {
    'saghen/blink.cmp',
    version = '1.*', -- stable v1, prebuilt binary
    dependencies = { 'rafamadriz/friendly-snippets' },
    lazy = false,
    config = function()
        require('blink.cmp').setup({
          keymap = { preset = 'default' }, -- <C-y> accept, <C-Space> open, <C-n>/<C-p> cycle
          appearance = { nerd_font_variant = 'mono' },
          completion = {
            documentation = { auto_show = true, auto_show_delay_ms = 200 },
          },
          sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' },
          },
          fuzzy = { implementation = 'prefer_rust_with_warning' },
        })
    end,
}
