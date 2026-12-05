-- Opening fzf file picker by default
-- config/nvim/init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.api.nvim_create_autocmd("VimEnter", {
  group = vim.api.nvim_create_augroup("DirPicker", { clear = true }),
  callback = function()
    if vim.fn.argc() ~= 1 then return end
    local arg = vim.fn.argv(0)
    if type(arg) ~= "string" then
      return
    end
    if vim.fn.isdirectory(arg) == 0 then
        return
    end
    vim.cmd.cd(vim.fn.fnameescape(vim.fn.fnamemodify(arg, ":p")))
    vim.cmd("bwipeout") -- drop the directory buffer
    vim.schedule(function()
      require("fzf-lua").files()
    end)
  end,
})


vim.g.mapleader = " "

require("config.lazy")
require('config.options')
require('config.keybinds')
require('config.autocmds')
require('config.toggle_foating')

local ok, matugen = pcall(require, 'matugen')
if ok then matugen.setup() end

