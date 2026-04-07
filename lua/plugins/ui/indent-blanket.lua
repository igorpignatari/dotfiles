return {
  {
    "lukas-reineke/indent-blankline.nvim",
    event = "BufReadPost",
    main = "ibl",
    opts = {
      indent = {
        char = "│",
        tab_char = "│",
      },
      scope = { enabled = false }, -- snacks.indent can take care of scope
      exclude = {
        filetypes = {
          "help", "dashboard", "lazy", "mason",
          "notify", "toggleterm", "lazyterm",
        },
      },
    },
  },
}
