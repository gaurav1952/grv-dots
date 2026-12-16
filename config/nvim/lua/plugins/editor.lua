-- lua/plugins/editor.lua
return {

   -- File Picker   
  {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",
    dependencies = { "nvim-mini/mini.icons" },
    opts = {},
    keys = {
      { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Grep" },
      { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Buffers" },
      { "<leader>fh", "<cmd>FzfLua helptags<cr>", desc = "Help" },
      { "<leader>fd", "<cmd>FzfLua diagnostics_workspace<cr>", desc = "Diagnostics" },
      { "<leader>fs", "<cmd>FzfLua lsp_document_symbols<cr>", desc = "Symbols" },
      { "<leader>fr", "<cmd>FzfLua resume<cr>", desc = "Resume" },
    },
  },

  --  Oil.nivm
    {
    "stevearc/oil.nvim",
    cmd = "Oil",
    keys = { { "-", "<cmd>Oil<cr>", desc = "Parent directory" } },
    opts = { default_file_explorer = false, view_options = { show_hidden = true } },
  },

  -- Neotree 
  {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        lazy = true,
        cmd="Neotree",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons",
        },
        opts = {
            close_if_last_window = false,
            enable_git_status = true,
            enable_diagnostics = true,
            filesystem = {
                follow_current_file = {
                    enabled = true,
                },
                filtered_items = {
                    hide_dotfiles = false,
                    hide_gitignored = true,
                },
                hijack_netrw_behavior = "disabled",
            },
            window = {
                position = "left",
                width = 32,
            },
        },
    },

    -- lua line
  -- {
  --     'nvim-lualine/lualine.nvim',
  --     dependencies = { 'nvim-tree/nvim-web-devicons' };
  --     require("lualine").setup({
  --         options = {
  --             icons_enabled = true,
  --             theme = 'auto',
  --             component_separators = { left = '', right = ''},
  --             section_separators = { left = '', right = ''},
  --             disabled_filetypes = {
  --               statusline = {},
  --               winbar = {},
  --             },
  --             ignore_focus = {},
  --             always_divide_middle = true,
  --             always_show_tabline = true,
  --             globalstatus = false,
  --             refresh = {
  --               statusline = 1000,
  --               tabline = 1000,
  --               winbar = 1000,
  --               refresh_time = 16, -- ~60fps
  --               events = {
  --                 'WinEnter',
  --                 'BufEnter',
  --                 'BufWritePost',
  --                 'SessionLoadPost',
  --                 'FileChangedShellPost',
  --                 'VimResized',
  --                 'Filetype',
  --                 'CursorMoved',
  --                 'CursorMovedI',
  --                 'ModeChanged',
  --               },
  --             }
  --           },
  --           sections = {
  --             lualine_a = {'mode'},
  --             lualine_b = {'branch', 'diff', 'diagnostics'},
  --             lualine_c = {'filename'},
  --             lualine_x = {'encoding', 'fileformat', 'filetype'},
  --             lualine_y = {'progress'},
  --             lualine_z = {'location'}
  --           },
  --           inactive_sections = {
  --             lualine_a = {},
  --             lualine_b = {},
  --             lualine_c = {'filename'},
  --             lualine_x = {'location'},
  --             lualine_y = {},
  --             lualine_z = {}
  --           },
  --           tabline = {},
  --           winbar = {},
  --           inactive_winbar = {},
  --           extensions = {}
  --               })
  -- };

  -- {
  --   "lewis6991/gitsigns.nvim",
  --   event = { "BufReadPre", "BufNewFile" },
  --   opts = {
  --     on_attach = function(buf)
  --       local gs = require("gitsigns")
  --       local m = function(l, r, d) vim.keymap.set("n", l, r, { buffer = buf, desc = d }) end
  --       m("]c", function()
  --         if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else gs.nav_hunk("next") end
  --       end, "Next hunk")
  --       m("[c", function()
  --         if vim.wo.diff then vim.cmd.normal({ "[c", bang = true }) else gs.nav_hunk("prev") end
  --       end, "Prev hunk")
  --       m("<leader>hs", gs.stage_hunk, "Stage hunk")
  --       m("<leader>hr", gs.reset_hunk, "Reset hunk")
  --       m("<leader>hp", gs.preview_hunk, "Preview hunk")
  --       m("<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
  --     end,
  --   },
  -- },

}
