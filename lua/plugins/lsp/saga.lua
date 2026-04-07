return {
  {
    "nvimdev/lspsaga.nvim",
    event = "LspAttach",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      --lightbulb
      lightbulb = {
        enable = true,
        sign = true,
        virtual_text = false, -- desativa o texto virtual ao lado do código
        debounce = 10,
      },
      -- winbar Breadcrumbs
      symbol_in_winbar = {
        enable = true,
        separator = " › ",
        hide_keyword = true,
        show_file = true,
        folder_level = 2,
      },
      -- Hover
      hover = {
        max_width = 0.6,
        max_height = 0.4,
        open_link = "gx",
      },
      -- Code actions
      code_action = {
        num_shortcut = true,
        show_server_name = true,
        extend_gitsigns = false,
        keys = {
          quit = "q",
          exec = "<CR>",
        },
      },
      -- Rename
      rename = {
        in_select = false,
        auto_save = false,
        keys = {
          quit = "<Esc>",
          exec = "<CR>",
          select = "x",
        },
      },
      -- Outline
      outline = {
        win_position = "right",
        win_width = 30,
        auto_preview = false,
        keys = {
          toggle_or_jump = "<CR>",
          quit = "q",
        },
      },
      -- Diagnostics
      diagnostic = {
        show_code_action = true,
        jump_num_shortcut = true,
        max_width = 0.8,
        keys = {
          exec_action = "<CR>",
          quit = "q",
        },
      },
      ui = {
        border = "rounded",
        devicon = true,
        title = true,
        expand = "▶",
        collapse = "▼",
        code_action = "󰌶",
      },
    },
  },
}
