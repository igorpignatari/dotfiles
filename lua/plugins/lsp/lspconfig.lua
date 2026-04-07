return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "folke/lazydev.nvim",
      "b0o/SchemaStore.nvim",
    },
    config = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      local on_attach = function(_, bufnr)
        require("domains.lsp.keymaps")(bufnr)
      end

      -- Nova API: vim.lsp.config ao invés de lspconfig[server].setup()
      vim.lsp.config("*", {
        capabilities = capabilities,
        on_attach = on_attach,
      })

      vim.lsp.config("omnisharp", {
        cmd = { "omnisharp" },
        settings = {
          FormattingOptions = { EnableEditorConfigSupport = true },
          RoslynExtensionsOptions = { EnableAnalyzersSupport = true },
        },
      })

      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            workspace = { checkThirdParty = false },
            telemetry = { enable = false },
            diagnostics = { globals = { "vim" } },
          },
        },
      })

      vim.lsp.config("jsonls", {
        settings = {
          json = {
            schemas = require("schemastore").json.schemas(),
            validate = { enable = true },
          },
        },
      })

      vim.lsp.config("ts_ls", {
        settings = {
          typescript = {
            preferences = {
              preferTypeOnlyAutoImports = true,
            },
          },
          javascript = {
            preferences = {
              preferTypeOnlyAutoImports = true,
            },
          },
        },
      })

      -- Habilita todos os servers configurados no mason
      vim.lsp.enable({
        "ts_ls",
        "pyright",
        "html",
        "cssls",
        "tailwindcss",
        "marksman",
        "omnisharp",
        "lua_ls",
        "jsonls",
      })
    end,
  },
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  {
    "b0o/SchemaStore.nvim",
    lazy = true,
  },
}
