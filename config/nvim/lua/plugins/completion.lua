return {
    {
        "saghen/blink.cmp",

        version = "1.*",

        dependencies = {
            "rafamadriz/friendly-snippets",
        },

        opts = {
            keymap = {
                preset = "default",
                ["<Tab>"] = {"accept", "fallback"}
            },

            appearance = {
                nerd_font_variant = "mono",
            },

            completion = {
                menu = {
                  border = "rounded",

                draw = {
                        columns = {
                            { "kind_icon" },
                            { "label", "label_description", gap = 1 },
                        },
                        padding = 1,
                        gap = 1,
                    },
                },
                documentation = {
                    auto_show = false,
                    window = {
                      border = "rounded",
                    },
                },
            },

            sources = {
                default = {
                    "lsp",
                    "path",
                    "snippets",
                    "buffer",
                },
            },
            fuzzy = {
                implementation = "prefer_rust_with_warning",
            },
        },
    },
}
