return {
  -- use fzf as search engine
  {
    "ibhagwan/fzf-lua",
    lazy = true,
    opts = {
      winopts = {
        height = 0.85,
        width = 0.85,
        preview = {
          layout = "flex",
          flip_columns = 120,
        },
      },
    },
  },
  -- snacks picker using fzf as backend
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        enabled = true,
        backend = "fzf-lua", -- usa fzf
        ui_select = true,    -- use vim.ui.select
      },
    },
  },
}
