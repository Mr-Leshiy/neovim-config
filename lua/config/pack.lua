-- Build hooks. Must be registered before vim.pack.add() so they also run on first install.
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if kind ~= 'install' and kind ~= 'update' then
      return
    end

    if name == 'nvim-treesitter' then
      if not ev.data.active then
        vim.cmd.packadd('nvim-treesitter')
      end
      vim.cmd('TSUpdate')
    elseif name == 'markdown-preview.nvim' then
      vim.system({ 'yarn', 'install' }, { cwd = ev.data.path .. '/app' })
    end
  end,
})

local gh = function(repo)
  return 'https://github.com/' .. repo
end

vim.pack.add({
  -- colorschemes
  gh('rebelot/kanagawa.nvim'),
  { src = gh('catppuccin/nvim'), name = 'catppuccin' },

  -- shared dependencies
  gh('nvim-lua/plenary.nvim'),
  gh('MunifTanjim/nui.nvim'),
  gh('nvim-tree/nvim-web-devicons'),

  -- completion
  { src = gh('saghen/blink.cmp'), version = vim.version.range('1') }, -- stable v1, prebuilt binary
  gh('rafamadriz/friendly-snippets'),

  -- editor
  gh('neovim/nvim-lspconfig'),
  { src = gh('nvim-treesitter/nvim-treesitter'), version = 'main' },
  gh('nvim-lualine/lualine.nvim'),
  { src = gh('nvim-neo-tree/neo-tree.nvim'), version = 'v3.x' },
  gh('MagicDuck/grug-far.nvim'),
  gh('iamcco/markdown-preview.nvim'),
  gh('Julian/lean.nvim'),

  -- git
  gh('NeogitOrg/neogit'),
  gh('esmuellert/codediff.nvim'),
  gh('m00qek/baleia.nvim'),
  gh('nvim-telescope/telescope.nvim'),
})

-- :Pack shows installed plugins (no network), :PackUpdate checks for updates.
-- In that buffer: ]] / [[ jump between plugins, K for details, :w applies, :q closes.
vim.api.nvim_create_user_command('Pack', function()
  vim.pack.update(nil, { offline = true })
end, { desc = 'Show plugins managed by vim.pack' })

vim.api.nvim_create_user_command('PackUpdate', function()
  vim.pack.update()
end, { desc = 'Check for plugin updates' })
