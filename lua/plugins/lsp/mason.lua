return {
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "ts_ls",
        "omnisharp",
        "pyright",
        "lua_ls",
        "html",
        "cssls",
        "tailwindcss",
        "jsonls",
        "marksman",
      },
      automatic_installation = false,
    },
  },
}
