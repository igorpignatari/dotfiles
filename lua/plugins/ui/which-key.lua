return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      delay = 300,
      icons = { mappings = true },
      spec = {
        { "<leader>l", group = "LSP" },
        { "<leader>b", group = "Buffer" },
        { "<leader>t", group = "Test" },
        { "<leader>u", group = "UI / Notifications" },
        { "<leader>S", group = "Split / Tab" },
        { "<leader>g", group = "Git" },
        { "<leader>d", group = "DAP" },
        { "<leader>f", group = "Find / Picker" },
        { "<leader>c", group = "Code" },
        { "<leader>h", group = "Hop" },
        { "<leader>x", group = "Trouble / Diagnostics" },
        { "<leader>s", group = "Search / Replace" },
        { "<leader>D", group = "DB" },
      },
    },
  },
}
