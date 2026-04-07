return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "windwp/nvim-ts-autotag",
    },
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "typescript",
          "tsx",
          "javascript",
          "lua",
          "python",
          "c_sharp",
          "html",
          "css",
          "json",
          "jsonc",
          "yaml",
          "markdown",
          "markdown_inline",
          "bash",
          "vim",
          "vimdoc",
          "regex",
        },
        auto_install = true,
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = {
          enable = true,
        },
      })

      -- autotag para HTML/TSX/JSX
      require("nvim-ts-autotag").setup()
    end,
  },
}
