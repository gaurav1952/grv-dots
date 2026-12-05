-- config/nvim/lua/toggle_foating 
local M = {}


local SCALE = 0.9 -- fraction of the current window's size

local function open_float(buf, win)
  local cols = vim.o.columns
  local lines = vim.o.lines - vim.o.cmdheight

  local w = math.floor(cols * SCALE)
  local h = math.floor(lines * SCALE)

  return vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = w,
    height = h,
    row = math.floor((cols - w ) / 2),
    col = math.floor((lines - h ) / 2),
    style = "minimal",
    border = "rounded",
  })
end

function M.toggle()
  local cur = vim.api.nvim_get_current_win()
  local cfg = vim.api.nvim_win_get_config(cur)

  --if floating then put in split agian 
  if cfg.relative ~= "" then
    local buf = vim.api.nvim_win_get_buf(cur)
    vim.api.nvim_win_close(cur, true)
    vim.cmd("vsplit")
    vim.api.nvim_win_set_buf(0, buf)
    return
  end

  local buf = vim.api.nvim_win_get_buf(cur)
  open_float(buf, cur)

  if #vim.api.nvim_tabpage_list_wins(0) > 2 then
    vim.api.nvim_win_close(cur, false)
  end
end

vim.keymap.set("n", "<leader>tf", M.toggle, { desc = "Toggle split <-> floating window" })

return M
