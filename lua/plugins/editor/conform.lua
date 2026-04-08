return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    opts = {
      formatters_by_ft = {
        typescript = { "biome_apply", "prettier", stop_after_first = true },
        typescriptreact = { "biome_apply", "prettier", stop_after_first = true },
        javascript = { "biome_apply", "prettier", stop_after_first = true },
        javascriptreact = { "biome_apply", "prettier", stop_after_first = true },
        json = { "biome_apply", "prettier", stop_after_first = true },
        html = { "prettier" },
        css = { "prettier" },
        markdown = { "prettier" },
        yaml = { "prettier" },
        python = { "black" },
        cs = { "csharpier" },
        lua = { "stylua" },
      },
      formatters = {
        biome_apply = {
          command = function()
            local local_biome = vim.fn.findfile("node_modules/.bin/biome", vim.fn.getcwd() .. ";")
            if local_biome ~= "" then
              return local_biome
            end
            return "biome"
          end,
          args = { "check", "--write", "--unsafe", "--stdin-file-path", "$FILENAME" },
          stdin = true,
        },
      },
      format_on_save = {
        timeout_ms = 1000, -- aumentei pq o --apply é mais lento
        lsp_fallback = true,
      },
    },
  },
}
