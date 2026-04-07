return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "night",
      transparent = false,
      terminal_colors = true,
      styles = {
        comments = { italic = true },
        keywords = { italic = true },
        functions = {},
        variables = {},
        sidebars = "dark",
        floats = "dark",
      },
      on_colors = function(colors)
        -- cores mais vibrantes
        colors.green = "#9ece6a"
        colors.blue = "#7aa2f7"
        colors.cyan = "#7dcfff"
        colors.magenta = "#bb9af7"
        colors.yellow = "#e0af68"
        colors.orange = "#ff9e64"
        colors.red = "#f7768e"
      end,
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd("colorscheme tokyonight-night")
    end,
  },
}
