return {
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      modes = {
        lsp_base = {
          params = {
            include_current = true,
          },
        },
      },
    },
  },
}
