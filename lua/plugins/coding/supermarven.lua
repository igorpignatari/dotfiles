return {
  {
    "supermaven-inc/supermaven-nvim",
    event = "InsertEnter",
    config = function()
      require("supermaven-nvim").setup({
        keymaps = {
          accept_suggestion = "<Tab>",
          clear_suggestion = "<C-]>",
          accept_word = "<C-j>",
        },
        ignore_filetypes = { "dashboard", "snacks_dashboard" },
        color = {
          suggestion_color = "#565f89",
          cta_color = "#7aa2f7",
        },
        log_level = "off",
      })
    end,
  },
}
