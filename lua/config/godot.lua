local M = {}

function M.setup()
  -- 1. Find project.godot in the current directory or any parent directory
  local project_file = vim.fs.find('project.godot', {
    upward = true,
    path = vim.fn.getcwd(),
  })[1]

  if project_file then
    local pipe = '/tmp/godot.pipe'
    -- Start the Neovim server if the pipe isn't already active
    if not vim.uv.fs_stat(pipe) then
      vim.fn.serverstart(pipe)
    end
  end

  -- 2. Connect to Godot's built-in Language Server (TCP port 6005)
  -- Works on Neovim 0.11+ (native vim.lsp.config) with fallback to nvim-lspconfig
  if vim.lsp and vim.lsp.config then
    vim.lsp.config('gdscript', {
      cmd = vim.lsp.rpc.connect('127.0.0.1', 6005),
      filetypes = { 'gd', 'gdscript', 'gdscript3' },
      root_markers = { 'project.godot', '.git' },
    })
    vim.lsp.enable('gdscript')
  else
    local ok, lspconfig = pcall(require, 'lspconfig')
    if ok then
      lspconfig.gdscript.setup({
        cmd = vim.lsp.rpc.connect('127.0.0.1', 6005),
      })
    end
  end
end

return M
