return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      dashboard = {
        enabled = true,
        sections = {
          { section = "header" },
          { section = "keys",         gap = 1,    padding = 1 },
          { section = "recent_files", indent = 2, padding = 1 },
          { section = "startup" },
        },
      },
      notifier = {
        enabled = true,
        timeout = 3000,
        style = "compact",
      },
      explorer = {
        enabled = true,
      },
      terminal = {
        enabled = true,
        win = {
          position = "bottom",
          height = 0.3,
          border = "rounded",
        },
        keys = {
          term_normal = {
            "<​Esc>",
            function(self)
              self:hide()
            end,
            mode = "t",
            expr = true,
            desc = "Hide terminal",
          },
        },
      },
      bigfile = { enabled = true },
      indent = { enabled = false },
      bufdelete = { enabled = true },
      quickfile = { enabled = true },
      statuscolumn = { enabled = true },
      words = { enabled = true },
    },
  },
}
