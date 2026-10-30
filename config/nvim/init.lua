vim.g.mapleader = " "

require('options')
require('keybinds')
require('lsp')
require('plugins')
require('find')
require('grep')
require('netrw')
require('status')



vim.diagnostic.config({ virtual_text = true })


local ok, matugen = pcall(require, 'matugen')
if ok then matugen.setup() end
