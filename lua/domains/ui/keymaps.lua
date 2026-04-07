return function()
  local map = vim.keymap.set

  -- Snacks
  map({ "n", "t" }, "<C-q>", function() Snacks.terminal.toggle() end, { silent = true, desc = "Toggle terminal" })
  map("n", "<leader>un", function() Snacks.notifier.show_history() end, { silent = true, desc = "Notification History" })
  map("n", "<leader>ud", function() Snacks.notifier.hide() end, { silent = true, desc = "Dismiss Notifications" })
  map("n", "<leader>bd", function() Snacks.bufdelete() end, { silent = true, desc = "Delete Buffer" })
  map("n", "<leader>bD", function() Snacks.bufdelete.all() end, { silent = true, desc = "Delete All Buffers" })
  map("n", "<leader>e", function() Snacks.picker.explorer() end, { silent = true, desc = "File Explorer" })

  -- Bufferline
  map("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { silent = true, desc = "Next Buffer" })
  map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { silent = true, desc = "Prev Buffer" })
  map("n", "<leader>bp", "<cmd>BufferLineTogglePin<CR>", { silent = true, desc = "Pin Buffer" })
  map("n", "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<CR>", { silent = true, desc = "Close Unpinned Buffers" })

  -- CCC
  map("n", "<leader>uC", "<cmd>CccPick<CR>", { silent = true, desc = "Color Picker" })
end
