return {
  {
    "RRethy/vim-illuminate",
    event = "BufReadPost",
    opts = {
      delay = 200,
      large_file_cutoff = 2000,
      large_file_overrides = {
        providers = { "lsp" },
      },
      filetypes_denylist = {
        "dashboard",
        "lazy",
        "mason",
        "help",
      },
    },
    config = function(_, opts)
      require("illuminate").configure(opts)
    end,
  },
}
