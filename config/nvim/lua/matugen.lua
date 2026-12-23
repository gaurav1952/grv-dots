 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#1c1e1e',
    base01 = '#282c34',
    base02 = '#313640',
    base03 = '#63696f',
    base04 = '#bbc2cf',
    base05 = '#fffcf8',
    base06 = '#fffcf8',
    base07 = '#fffcf8',
    base08 = '#ff6b5a',
    base09 = '#98be65',
    base0A = '#f2c481',
    base0B = '#51afef',
    base0C = '#c5e996',
    base0D = '#8ac9f4',
    base0E = '#f3c98b',
    base0F = '#f8dfba',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#fffcf8',          bg = '#1c1e1e' })
  hi('TelescopeBorder',         { fg = '#63696f',             bg = '#1c1e1e' })
  hi('TelescopePromptNormal',   { fg = '#fffcf8',          bg = '#1c1e1e' })
  hi('TelescopePromptBorder',   { fg = '#63696f',             bg = '#1c1e1e' })
  hi('TelescopePromptPrefix',   { fg = '#51afef',             bg = '#1c1e1e' })
  hi('TelescopePromptCounter',  { fg = '#bbc2cf',  bg = '#1c1e1e' })
  hi('TelescopePromptTitle',    { fg = '#1c1e1e',             bg = '#51afef' })
  hi('TelescopePreviewTitle',   { fg = '#1c1e1e',             bg = '#f2c481' })
  hi('TelescopeResultsTitle',   { fg = '#1c1e1e',             bg = '#98be65' })
  hi('TelescopeSelection',      { fg = '#fffcf8',          bg = '#313640' })
  hi('TelescopeSelectionCaret', { fg = '#51afef',             bg = '#313640' })
  hi('TelescopeMatching',       { fg = '#51afef',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#fffcf8',          bg = '#1c1e1e' })
  hi('MiniPickBorder',         { fg = '#63696f',             bg = '#1c1e1e' })
  hi('MiniPickPrompt',   { fg = '#fffcf8',          bg = '#1c1e1e' })
  hi('MiniPickPromptPrefix',   { fg = '#51afef',             bg = '#1c1e1e' })
  hi('MiniPickBorderText',    { fg = '#1c1e1e',             bg = '#51afef' })
  hi('MiniPickMatchCurrent',      { fg = '#fffcf8',          bg = '#313640' })
  hi('MiniPickPromptCaret', { fg = '#51afef',             bg = '#313640' })
  hi('MiniPickMatchRanges',       { fg = '#51afef',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
