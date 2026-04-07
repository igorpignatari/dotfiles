return {
  -- Color picker
  {
    "uga-rosa/ccc.nvim",
    event = "BufReadPost",
    opts = {
      highlighter = {
        auto_enable = true,
        lsp = true,
      },
    },
  },
  -- Tailwind colors in autocomplete
  {
    "roobert/tailwindcss-colorizer-cmp.nvim",
    opts = { color_square_width = 2 },
  },
}
