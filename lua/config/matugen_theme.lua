local M = {}

local palette_path = vim.fn.stdpath('config') .. '/lua/colors.lua'

local function apply()
  package.loaded['colors'] = nil

  local ok, palette = pcall(require, 'colors')
  if not ok or type(palette) ~= 'table' or type(palette.colors) ~= 'table' then
    vim.notify('Matugen Neovim palette could not be loaded', vim.log.levels.WARN)
    return
  end

  local c = palette.colors

  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- Editor surfaces: preserve transparency for your Hyprland setup.
  hl('Normal', { fg = c.fg, bg = 'NONE' })
  hl('NormalNC', { fg = c.fg, bg = 'NONE' })
  hl('NormalFloat', { fg = c.fg, bg = 'NONE' })
  hl('SignColumn', { bg = 'NONE' })
  hl('EndOfBuffer', { fg = c.comment, bg = 'NONE' })
  hl('LineNr', { fg = c.comment, bg = 'NONE' })
  hl('CursorLineNr', { fg = c.primary, bold = true, bg = 'NONE' })
  hl('CursorLine', { bg = 'NONE' })
  hl('Visual', { bg = c.selection })
  hl('Search', { fg = c.on_primary, bg = c.primary })
  hl('IncSearch', { fg = c.on_primary, bg = c.tertiary })
  hl('Pmenu', { fg = c.fg, bg = c.surface_container })
  hl('PmenuSel', { fg = c.fg, bg = c.selection })
  hl('FloatBorder', { fg = c.border, bg = 'NONE' })
  hl('WinSeparator', { fg = c.border, bg = 'NONE' })

  -- Syntax highlighting.
  hl('Comment', { fg = c.comment, italic = true })
  hl('String', { fg = c.green })
  hl('Character', { fg = c.green })
  hl('Number', { fg = c.tertiary })
  hl('Float', { fg = c.tertiary })
  hl('Boolean', { fg = c.tertiary })
  hl('Constant', { fg = c.tertiary })
  hl('Identifier', { fg = c.secondary })
  hl('Function', { fg = c.primary, bold = true })
  hl('Statement', { fg = c.primary })
  hl('Keyword', { fg = c.magenta })
  hl('Conditional', { fg = c.magenta })
  hl('Repeat', { fg = c.magenta })
  hl('Operator', { fg = c.fg })
  hl('Type', { fg = c.secondary })
  hl('Structure', { fg = c.secondary })
  hl('Special', { fg = c.tertiary })
  hl('PreProc', { fg = c.magenta })
  hl('Error', { fg = c.error })
  hl('Todo', { fg = c.on_primary, bg = c.primary, bold = true })


  -- Tree-sitter captures: richer highlighting across supported languages.
  hl('@variable', { fg = c.fg })
  hl('@variable.parameter', { fg = c.secondary, italic = true })
  hl('@variable.builtin', { fg = c.tertiary })
  hl('@constant', { fg = c.tertiary })
  hl('@constant.builtin', { fg = c.tertiary, italic = true })

  hl('@function', { fg = c.primary, bold = true })
  hl('@function.call', { fg = c.primary })
  hl('@function.method', { fg = c.primary, bold = true })
  hl('@function.method.call', { fg = c.primary })
  hl('@constructor', { fg = c.secondary, bold = true })

  hl('@type', { fg = c.secondary })
  hl('@type.builtin', { fg = c.tertiary, italic = true })
  hl('@property', { fg = c.secondary })
  hl('@field', { fg = c.secondary })
  hl('@namespace', { fg = c.magenta })

  hl('@keyword', { fg = c.magenta, italic = true })
  hl('@keyword.return', { fg = c.magenta, bold = true })
  hl('@operator', { fg = c.fg })
  hl('@string', { fg = c.green })
  hl('@string.escape', { fg = c.tertiary, bold = true })
  hl('@number', { fg = c.tertiary })
  hl('@boolean', { fg = c.tertiary })
  hl('@comment', { fg = c.comment, italic = true })

  -- C/C++-specific captures.
  hl('@module.cpp', { fg = c.secondary })
  hl('@preproc', { fg = c.magenta })
  hl('@include', { fg = c.magenta })



  -- Diagnostics.
  hl('DiagnosticError', { fg = c.error })
  hl('DiagnosticWarn', { fg = c.tertiary })
  hl('DiagnosticInfo', { fg = c.secondary })
  hl('DiagnosticHint', { fg = c.green })
  hl('DiagnosticUnderlineError', { undercurl = true, sp = c.error })
  hl('DiagnosticUnderlineWarn', { undercurl = true, sp = c.tertiary })

  -- Neo-tree transparency.
  hl('NeoTreeNormal', { fg = c.fg, bg = 'NONE' })
  hl('NeoTreeNormalNC', { fg = c.fg, bg = 'NONE' })
  hl('NeoTreeEndOfBuffer', { fg = c.comment, bg = 'NONE' })
end

function M.setup()
  vim.opt.termguicolors = true
  apply()

  -- Matugen rewrites colors.lua when the wallpaper palette changes.
  local watcher = vim.uv.new_fs_event()
  if not watcher then
    return
  end

  local debounce
  local function restart_watch()
    watcher:stop()
    watcher:start(palette_path, {}, function(err)
      if err then
        return
      end

      vim.schedule(function()
        if debounce then
          debounce:stop()
          debounce:close()
        end

        debounce = vim.uv.new_timer()
        debounce:start(150, 0, function()
          vim.schedule(function()
            apply()
          end)
        end)
      end)
    end)
  end

  restart_watch()
end

return M
