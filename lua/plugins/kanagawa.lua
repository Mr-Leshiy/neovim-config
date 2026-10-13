return {
  'rebelot/kanagawa.nvim',
  lazy = false,    -- load during startup, colorschemes shouldn't be lazy-loaded
  priority = 1000, -- load before other plugins
  config = function()
    vim.cmd('colorscheme kanagawa')
  end,
}
