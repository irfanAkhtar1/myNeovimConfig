return {
  'nvim-neo-tree/neo-tree.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons',
    'MunifTanjim/nui.nvim',
  },
  lazy = false,
  keys = {
    { '\\', ':Neotree reveal<CR>', desc = 'NeoTree reveal', silent = true },
  },
  config = function()
    require('neo-tree').setup({
      filesystem = {
        window = {
          mappings = {
            ['\\'] = 'close_window',

            ['d'] = function(state)
              local node = state.tree:get_node()
              local path = node:get_id()

              vim.ui.input({
                prompt = 'Move "' .. node.name .. '" to Trash? (y/n): '
              }, function(input)
                if input ~= 'y' then
                  return
                end

                vim.fn.jobstart({ 'gio', 'trash', path }, {
                  on_exit = function(_, code)
                    vim.schedule(function()
                      if code == 0 then
                        require('neo-tree.sources.manager').refresh('filesystem')
                      else
                        vim.notify('Failed to move to Trash', vim.log.levels.ERROR)
                      end
                    end)
                  end,
                })
              end)
            end,
          },
        },
      },
    })
  end,
}
