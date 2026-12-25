-- =============================================================================
--  irfan's neovim config (kickstart base)
--  github: irfanAkhtar1
-- =============================================================================
require('config.options')
require('config.keymaps')
require('config.diagnostics')
require('config.autocmds')


-- ─── Lazy Bootstrap ──────────────────────────────────────────────────────────
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim' 


if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system {
    'git', 'clone', '--filter=blob:none', '--branch=stable',
    'https://github.com/folke/lazy.nvim.git', lazypath,
  }
  if vim.v.shell_error ~= 0 then error('Error cloning lazy.nvim:\n' .. out) end
end
vim.opt.rtp:prepend(lazypath)

vim.opt.shell = "/usr/bin/fish"

-- ─── Plugins ────────────────────────────────────────────────────────────────
-- every file in lua/custom/plugins/*.lua gets picked automatically
require('lazy').setup({
  require 'kickstart.plugins.autopairs',
  require 'kickstart.plugins.neo-tree',

  { import = 'custom.plugins' },
}, {

  git = {
      timeout = 300,
  },

  ui = {
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘', config = '🛠', event = '📅', ft = '📂',
      init = '⚙', keys = '🗝', plugin = '🔌', runtime = '💻',
      require = '🌙', source = '📄', start = '🚀', task = '📌', lazy = '💤 ',
    },
  },
})

require('config.godot').setup()

-- vim: ts=2 sts=2 sw=2 et
