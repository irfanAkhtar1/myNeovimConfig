-- local util = require('config.util')
--
-- -- Colorscheme + transparent bg on enter
-- vim.api.nvim_create_autocmd('VimEnter', {
--   callback = function()
--     vim.cmd.colorscheme 'gruvbox'
--     util.set_transparent()
--   end,
-- })
--
-- -- Yank highlight
-- vim.api.nvim_create_autocmd('TextYankPost', {
--   desc     = 'Highlight on yank',
--   group    = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
--   callback = function() vim.hl.on_yank() end,
-- })


-- Automatically save the current Neovim workspace
vim.api.nvim_create_autocmd("VimLeavePre", {
  callback = function()
    local session_dir = vim.fn.expand("~/.config/nvim/sessions")
    vim.fn.mkdir(session_dir, "p")

    local cwd = vim.fn.getcwd()
    local name = cwd:gsub("^" .. vim.env.HOME, ""):gsub("[^%w]+", "_")

    vim.cmd("mksession! " .. session_dir .. "/" .. name .. ".vim")
  end,
})
