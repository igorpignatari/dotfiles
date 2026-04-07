return function()
  local map = vim.keymap.set

  -- Hop
  map("n", "<leader>hw", "<cmd>HopWord<CR>", { silent = true, desc = "Hop Word" })
  map("n", "<leader>hl", "<cmd>HopLine<CR>", { silent = true, desc = "Hop Line" })
  map("n", "<leader>hc", "<cmd>HopChar1<CR>", { silent = true, desc = "Hop Char" })
  map("n", "<leader>hh", "<cmd>HopChar2<CR>", { silent = true, desc = "Hop 2 Chars" })
  map("n", "<leader>hp", "<cmd>HopPattern<CR>", { silent = true, desc = "Hop Pattern" })

  -- Gitsigns
  map("n", "]h", "<cmd>Gitsigns next_hunk<CR>", { silent = true, desc = "Next Hunk" })
  map("n", "[h", "<cmd>Gitsigns prev_hunk<CR>", { silent = true, desc = "Prev Hunk" })
  map("n", "<leader>gs", "<cmd>Gitsigns stage_hunk<CR>", { silent = true, desc = "Stage Hunk" })
  map("v", "<leader>gs", "<cmd>Gitsigns stage_hunk<CR>", { silent = true, desc = "Stage Hunk" })
  map("n", "<leader>gS", "<cmd>Gitsigns stage_buffer<CR>", { silent = true, desc = "Stage Buffer" })
  map("n", "<leader>gu", "<cmd>Gitsigns undo_stage_hunk<CR>", { silent = true, desc = "Undo Stage Hunk" })
  map("n", "<leader>gr", "<cmd>Gitsigns reset_hunk<CR>", { silent = true, desc = "Reset Hunk" })
  map("v", "<leader>gr", "<cmd>Gitsigns reset_hunk<CR>", { silent = true, desc = "Reset Hunk" })
  map("n", "<leader>gR", "<cmd>Gitsigns reset_buffer<CR>", { silent = true, desc = "Reset Buffer" })
  map("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", { silent = true, desc = "Preview Hunk" })
  map("n", "<leader>gB", "<cmd>Gitsigns blame_line<CR>", { silent = true, desc = "Blame Line" })
  map("n", "<leader>gd", "<cmd>Gitsigns diffthis<CR>", { silent = true, desc = "Diff This" })

  -- Spectre
  map("n", "<leader>sr", "<cmd>Spectre<CR>", { silent = true, desc = "Search & Replace (project)" })
  map("n", "<leader>sR", function()
    require("spectre").open_visual({ select_word = true })
  end, { silent = true, desc = "Search & Replace (word)" })
  map("v", "<leader>sR", function()
    require("spectre").open_visual()
  end, { silent = true, desc = "Search & Replace (selection)" })

  -- Trouble
  map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", { silent = true, desc = "Diagnostics" })
  map("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>",
    { silent = true, desc = "Buffer Diagnostics" })
  map("n", "<leader>xl", "<cmd>Trouble loclist toggle<CR>", { silent = true, desc = "Location List" })
  map("n", "<leader>xq", "<cmd>Trouble qflist toggle<CR>", { silent = true, desc = "Quickfix List" })
  map("n", "<leader>xr", "<cmd>Trouble lsp toggle<CR>", { silent = true, desc = "LSP References" })

  -- Todo Comments
  map("n", "]t", function() require("todo-comments").jump_next() end, { silent = true, desc = "Next Todo" })
  map("n", "[t", function() require("todo-comments").jump_prev() end, { silent = true, desc = "Prev Todo" })
  map("n", "<leader>xt", "<cmd>Trouble todo toggle<CR>", { silent = true, desc = "Todo List" })
end
