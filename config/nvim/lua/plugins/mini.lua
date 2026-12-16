return {
  { "nvim-mini/mini.pairs", event = "InsertEnter", opts = {} },
  { "nvim-mini/mini.surround", event = "VeryLazy", opts = {} }, -- sa / sd / sr
  { "nvim-mini/mini.ai", event = "VeryLazy", opts = {} },       -- better a/i text objects
  { 'nvim-mini/mini.notify', version = '*', opts = {} },
  {
      "nvim-mini/mini.icons",
      opts = {
        extension = { nix = { glyph = "\u{f313}", hl = "MiniIconsAzure" } },
      },
  },
}
