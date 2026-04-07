return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "windwp/nvim-ts-autotag",
    },
    config = function()
      require("nvim-treesitter").setup({
        ensure_installed = {
          "typescript", "tsx", "javascript", "lua", "python",
          "c_sharp", "html", "css", "json", "jsonc", "yaml",
          "markdown", "markdown_inline", "bash", "vim", "vimdoc", "regex",
        },
        auto_install = true,
      })

      -- Activa highlight manualmente via autocmd
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          local ok = pcall(vim.treesitter.start)
          if not ok then
            vim.treesitter.stop()
          end
        end,
      })

      require("nvim-ts-autotag").setup()
    end,
  },
}
