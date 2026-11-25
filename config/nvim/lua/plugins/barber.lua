return {
  'nanozuki/tabby.nvim',
  event = 'VimEnter',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  init = function()
    vim.o.showtabline = 2 -- always show the tabline
  end,
  opts = function()
    local theme = {
      fill = 'TabLineFill',
      current = 'TabLineSel',
      tab = 'TabLine',
    }
    return {
      line = function(line)
        return {
          line.tabs().foreach(function(tab)
            local hl = tab.is_current() and theme.current or theme.tab
            return {
              ' ',
              tab.number(),
              ' ',
              tab.name(),
              ' ',
              tab.close_btn('×'),
              ' ',
              hl = hl,
              margin = ' ',
            }
          end),
          line.spacer(),
          hl = theme.fill,
        }
      end,
      option = {
        buf_name = { mode = 'tail' }, -- show file name only, not the full path
      },
    }
  end,
}
