return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',

    config = function()
      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site", 
      })

      vim.treesitter.language.register(
        "bash",  -- <- parser name 
        {"sh"}   -- <- neovim file type 
      )

      vim.treesitter.language.register(
        "javascript",  -- <- parser name 
        {"javascriptreact"}   -- <- neovim file type 
      ) 

      local filetypes = {
        "go",
        "gomod",
        "gosum",
        "gowork",


        "javascript",
        "javascriptreact",

        "html",
        "css",

        "python",
        "lua",

        "c",
        "cpp",


        "sh",
        "bash",
        "fish",

        "sql",
        "nix",
        "zig",


        "json",
        "yaml",
        "markdown",
        "vim",
        "help",

      }

      local group  = vim.api.nvim_create_augroup (
        "TreesitterConfig",
        {clear = true}
      )

      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        pattern = filetypes,

        callback = function(args)
          -- highlighting 
            -- vim.treesitter.start(args.buf)

            local ok = pcall(
              vim.treesitter.start,
              args.buf
            )

            if not ok then 
              return
            end


            local win = vim.fn.bufwinid(args.buf)

            if win ~= -1 then
              vim.wo[win].foldmethod = "expr"

              vim.wo[win].foldexpr = 
                "v:lua.vim.treesitter.foldexpr()"

                vim.wo[win].foldlevel = 99
            end

        end, 
      })

    end,

  }

}
