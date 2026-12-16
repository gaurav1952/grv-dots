--  { desc = "Open parent directory" })
-- Half page jump with centered cursor
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("i", "jj", "<Esc>")

--- Move between splits
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to lower split" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to upper split" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })



-- vim.keymap.set("n", "<Esc>", "<Cmd>nohlsearch<CR>", {desc = "Clear search hightlight"})
vim.keymap.set({"n", "x"}, "<C-s>", "<Cmd>:w<cr>")

-- Clear hl in search
vim.keymap.set("n", "<Esc><Esc>", "<cmd>:nohlsearch<CR>", { desc = "Clear Search highlight"})


vim.keymap.set("n", "H", "<cmd>bprevious<cr>", { desc = "Previous tab" })
vim.keymap.set("n", "L", "<cmd>bnext<cr>", { desc = "Next tab" })
vim.keymap.set("n", "<A-H>", "<cmd>tabmove -1<cr>", { desc = "Move tab left" })
vim.keymap.set("n", "<A-L>", "<cmd>tabmove +1<cr>", { desc = "Move tab right" })

local function close_oil()
  if vim.bo.filetype == "oil" then
    require("oil").close()
  end
end

vim.keymap.set("n", "<leader>e", function()
  close_oil()
  vim.cmd("Neotree toggle")
end, {desc = "Toggle Neo-tree"})

vim.keymap.set("n", "<leader>E", function()
  close_oil()
  vim.cmd("Neotree filesystem reveal")
end, {desc = "Reveal in Neo-tree"})

-- vim.keymap.set("n", "<leader>tt", function()
--     require("config.terminal").toggle()
-- end, { desc = "Toggle floating terminal" })

