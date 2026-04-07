return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "tokyonight",
        globalstatus = true,
        disabled_filetypes = {
          statusline = { "dashboard", "snacks_dashboard", "alpha", "starter" },
        },
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
      },
      sections = {
        lualine_a = {
          {
            "mode",
            fmt = function(mode)
              local icons = {
                NORMAL = "󰋜",
                INSERT = "󰏫",
                VISUAL = "󰈈",
                ["V-LINE"] = "󰈈",
                ["V-BLOCK"] = "󰈈",
                COMMAND = "󰘳",
                REPLACE = "󰛔",
                TERMINAL = "",
              }
              return icons[mode] or mode
            end,
          },
        },
        lualine_b = {
          { "branch", icon = "" },
          {
            "diff",
            symbols = { added = " ", modified = " ", removed = " " },
          },
        },
        lualine_c = {
          {
            "filename",
            path = 0,
            symbols = {
              modified = " ●",
              readonly = " ",
              unnamed = "[No Name]",
            },
          },
          {
            function()
              local ok, blame = pcall(require("gitsigns").get_current_line_blame)
              if not ok or not blame then return "" end
              if blame.author == "Not Committed Yet" then return "" end
              return string.format(" %s · %s", blame.author, blame.summary)
            end,
            color = { fg = "#565f89" },
            cond = function()
              return vim.bo.filetype ~= "dashboard"
            end,
          },
        },
        lualine_x = {
          {
            "diagnostics",
            sources = { "nvim_lsp" },
            symbols = {
              error = " ",
              warn = " ",
              info = " ",
              hint = "󰝶 ",
            },
          },
          {
            function()
              local clients = vim.lsp.get_clients({ bufnr = 0 })
              if #clients == 0 then return "" end
              local names = {}
              for _, c in ipairs(clients) do
                if c.name ~= "copilot" then
                  table.insert(names, c.name)
                end
              end
              return "󰒋 LSP: " .. table.concat(names, ", ")
            end,
            color = { fg = "#7aa2f7" },
          },
          { "filetype", icon_only = false },
        },
        lualine_y = {
          { "progress", separator = " ",                  padding = { left = 1, right = 0 } },
          { "location", padding = { left = 0, right = 1 } },
        },
        lualine_z = {},
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { { "filename", path = 0 } },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
      },
    },
  },
}
