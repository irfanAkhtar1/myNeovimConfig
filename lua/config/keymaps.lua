local map = vim.keymap.set

-- ─── Search & Navigation ─────────────────────────────────────────────────────
map("n", "<leader>r", "<cmd>Telescope oldfiles<CR>", { desc = "Recent Files" })
map('n', '<Esc>', '<cmd>nohlsearch<CR>',             { desc = 'Clear search highlights' })

-- ─── File Saving ─────────────────────────────────────────────────────────────
map('i', '<C-s>', '<Esc>:w<CR>', { desc = 'Exit insert and save' })
map('n', '<C-s>', ':w<CR>',      { desc = 'Save file' })

-- ─── Sidebar File Tree ───────────────────────────────────────────────────────
map('n', '<leader>e', ':Neotree toggle position=right<CR>', { desc = 'Toggle [E]xplorer' })

-- ─── Neovim Config Management ────────────────────────────────────────────────
map('n', '<leader>cc', function()
  require('telescope.builtin').find_files { cwd = '/home/irfan_akhtar/.config/nvim' }
end, { desc = 'Open [C]onfig files' })

map('n', '<leader>ci', function()
  vim.cmd('edit /home/irfan_akhtar/.config/nvim/init.lua')
end, { desc = 'Open [C]onfig [I]nit' })

map('n', '<leader>cd', function()
  vim.cmd('cd %:p:h')
  print('cwd: ' .. vim.fn.getcwd())
end, { desc = '[C]hange [D]irectory to current file' })

-- ─── Code Editing Utilities ──────────────────────────────────────────────────
map('v', '<', '<gv', { desc = 'Indent left (stay in visual)' })
map('v', '>', '>gv', { desc = 'Indent right (stay in visual)' })

-- ─── Buffer Control & Layout Ordering ────────────────────────────────────────
map('n', '<S-h>',     ':BufferLineCyclePrev<CR>', { desc = 'Prev buffer' })
map('n', '<S-l>',     ':BufferLineCycleNext<CR>', { desc = 'Next buffer' })
map('n', '<leader>x', ':bd<CR>',                  { desc = 'Close buffer' })


map('n', 'zz', function()
  if #vim.fn.getbufinfo({ buflisted = 1 }) > 1 then
    vim.cmd('bd!')
  else
    print('Cannot close the last buffer!')
  end
end, { desc = 'Force close buffer' })

map('n', '<leader>]]', ':BufferLineMoveNext<CR>',  { desc = 'Move buffer right' })
map('n', '<leader>[[', ':BufferLineMovePrev<CR>',  { desc = 'Move buffer left' })

-- ─── Project Workspaces & Sessions ───────────────────────────────────────────
local function get_session_file()
  local folder_name = vim.fs.basename(vim.uv.cwd())
  return folder_name .. '.vim'
end

map('n', '<leader>ws', function()
  local filename = get_session_file()
  vim.cmd('mksession! ' .. filename)
  print("💾 Session saved as: " .. filename)
end, { desc = 'Session: Save workspace layout' })

map('n', '<leader>wl', function()
  local filename = get_session_file()
  if vim.fn.filereadable(filename) == 1 then
    vim.cmd('source ' .. filename)
    print("📂 Session loaded: " .. filename)
  else
    print("❌ No session file found named: " .. filename)
  end
end, { desc = 'Session: Load workspace layout' })

-- ─── C++ Project Automation (Multi-File Compiler) ───────────────────────────
map('n', '<leader>cr', function()
  -- 1. Auto-save all modified layout files
  vim.cmd('wa')
  -- 2. Scrape and compile all source files (*.cpp) inside your current active root folder
  local compile_cmd = "g++ -std=c++20 *.cpp -o app"
  local final_cmd = string.format("%s && ./app", compile_cmd)
  -- 3. Open a fluid horizontal panel and run the build binary
  vim.cmd('split | terminal ' .. final_cmd)
  vim.cmd('startinsert')
end, { desc = 'C++: [C]ompile and [R]un multi-file project' })

-- ─── Window Controls & Focus Splits ──────────────────────────────────────────
map('n', '<C-h>', '<C-w><C-h>', { desc = 'Focus left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Focus right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Focus lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Focus upper window' })

-- ─── Diagnostics & System Environment ────────────────────────────────────────
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
map('t', '<Esc><Esc>', '<C-\\><C-n>',           { desc = 'Exit terminal mode' })

-- ─── Interactive Tool Frameworks (Love2D) ────────────────────────────────────
map('n', '<leader>vr', function()
  vim.cmd('term love .')
end, { desc = '[R]un love . (no project check)' })

-- ─── Multi-Language Standalone Single-File Evaluators ────────────────────────
-- ─── Multi-Language Standalone Single-File Evaluators ────────────────────────
map('n', '<leader>5', function()
  local ft   = vim.bo.filetype
  local file = vim.fn.expand('%:p')

  if ft == 'python' then
    vim.cmd('term python "' .. file .. '"')

  elseif ft == 'javascript' then
    vim.cmd('term node "' .. file .. '"')

  elseif ft == 'typescript' then
    vim.cmd('term npx ts-node "' .. file .. '"')

  elseif ft == 'c' then
    vim.cmd('term gcc "' .. file .. '" -o out && ./out')

  elseif ft == 'cpp' then
    local name = vim.fn.expand('%:t:r')
    local dir  = vim.fn.expand('%:p:h')

    vim.cmd(
      'term g++ "' .. file ..
      '" -o "' .. dir .. '/' .. name ..
      '" && "' .. dir .. '/' .. name .. '"'
    )

  elseif ft == 'lua' then
    vim.cmd('term lua "' .. file .. '"')

  elseif ft == 'asm' or ft == 'nasm' then
    local name = vim.fn.expand('%:t:r')
    local dir  = vim.fn.expand('%:p:h')

    vim.cmd(
      'term nasm -f elf64 -g -F dwarf "' .. file ..
      '" -o "' .. dir .. '/' .. name .. '.o" && ' ..
      'ld "' .. dir .. '/' .. name .. '.o" -o "' ..
      dir .. '/' .. name .. '" && "' ..
      dir .. '/' .. name .. '"'
    )

  elseif ft == 'cs' then
    vim.cmd('term dotnet run')

  elseif ft == 'rust' then
    local name = vim.fn.expand('%:t:r')
    local dir = vim.fn.expand('%:p:h')
    local output = dir .. '/' .. name

    vim.cmd('term rustc ' .. vim.fn.shellescape(file) ..
      ' -o ' .. vim.fn.shellescape(output) ..
      ' && ' .. vim.fn.shellescape(output))

  else
    print('No runner for filetype: ' .. ft)
  end
end, { desc = 'Run current file' })


-- ─── Disabling Restrictive Arrow Keys ────────────────────────────────────────
local opts = { noremap = true, silent = true }
vim.keymap.set({ "n", "i", "v" }, "<Up>",    "<Nop>", opts)
vim.keymap.set({ "n", "i", "v" }, "<Down>",  "<Nop>", opts)
vim.keymap.set({ "n", "i", "v" }, "<Left>",  "<Nop>", opts)
vim.keymap.set({ "n", "i", "v" }, "<Right>", "<Nop>", opts)
