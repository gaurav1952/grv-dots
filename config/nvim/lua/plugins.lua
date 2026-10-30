vim.pack.add({
    'https://github.com/stevearc/oil.nvim',
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/RRethy/base16-nvim'
})

require("oil").setup({
  default_file_explorer = false,
  columns = {
    "icon",
    -- "permissions",
    -- "size",
    -- "mtime",
  },

  delete_to_trash = false,
})
