return {
  'saghen/blink.cmp',
  dependencies = { 'rafamadriz/friendly-snippets' },
  version = '1.*', -- pull a prebuilt binary; pin to stable v1 (v2 has breaking changes)
  event = 'InsertEnter', -- lazy-load when you start typing
  opts = {
    keymap = { preset = 'default' }, -- <C-y> accept, <C-Space> open, <C-n>/<C-p> cycle
    appearance = { nerd_font_variant = 'mono' },
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 200 },
    },
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
    },
    fuzzy = { implementation = 'prefer_rust_with_warning' },
  },
}
