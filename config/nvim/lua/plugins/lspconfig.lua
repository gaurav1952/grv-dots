return {
    {
        "neovim/nvim-lspconfig",

        lazy = false,
        config = function()

          vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        runtime = { version = "LuaJIT" },
                        diagnostics = { globals = { "vim" } },
                        workspace = {
                            checkThirdParty = false,
                            library = { vim.env.VIMRUNTIME },
                            ignoreDir = { ".git", "result", ".direnv", "node_modules" },
                        },
                        telemetry = { enable = false },
                    },
                },
            })

            vim.lsp.config("nixd", {
              settings = {
                nixd = {
                  options = {
                    nixos = {
                      expr = '(builtins.getFlake "/home/g4ur4v/grv-dots").nixosConfigurations.grv.options'
                    },
                    home_manager = {
                      expr = '(builtins.getFlake "/home/g4ur4v/grv-dots").homeConfigurations.grv.options'
                    },
                  },
                },
              },
            })

            local servers = {
                "gopls",
                "ts_ls",
                "html",
                "cssls",
                "pyright",
                "lua_ls",
                "clangd",
                "bashls",
                "sqls",
                "nixd",
            }
            vim.lsp.enable(servers)


            vim.diagnostic.config({
                virtual_text = true,
                severity_sort = true,
                float = { border = "rounded" },
            })
        end,
    },
}
