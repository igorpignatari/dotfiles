return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufWritePost", "BufNewFile" },
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        typescript = {},
        typescriptreact = {},
        javascript = {},
        javascriptreact = {},
        json = { "biomejs" },
        python = { "ruff" },
        markdown = { "markdownlint" },
      }

      local function get_js_linters(ctx)
        local has_biome = vim.fs.find(
          { "biome.json", "biome.jsonc" },
          { path = ctx, upward = true }
        )[1] ~= nil

        if has_biome then
          return { "biomejs" }
        end

        local has_eslint = vim.fs.find(
          { ".eslintrc", ".eslintrc.js", ".eslintrc.json", "eslint.config.js" },
          { path = ctx, upward = true }
        )[1] ~= nil

        if has_eslint then
          return { "eslint_d" }
        end

        return {}
      end

      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        callback = function()
          local ft = vim.bo.filetype
          local js_fts = { typescript = true, typescriptreact = true, javascript = true, javascriptreact = true }

          if js_fts[ft] then
            local linters = get_js_linters(vim.api.nvim_buf_get_name(0))
            lint.try_lint(linters)
          else
            lint.try_lint()
          end
        end,
      })
    end,
  },
}
