return function()
  local map = vim.keymap.set

  -- Conform: format manual
  map("n", "<leader>cf", function()
    require("conform").format({ async = true, lsp_fallback = true })
  end, { silent = true, desc = "Format File" })
  map("v", "<leader>cf", function()
    require("conform").format({ async = true, lsp_fallback = true })
  end, { silent = true, desc = "Format Selection" })

  -- Snacks Picker: Files
  map("n", "<leader>ff", function() Snacks.picker.files() end, { silent = true, desc = "Find Files" })
  map("n", "<leader>fF", function() Snacks.picker.files({ cwd = vim.fn.expand("%:p:h") }) end,
    { silent = true, desc = "Find Files (current dir)" })
  map("n", "<leader>fr", function() Snacks.picker.recent() end, { silent = true, desc = "Recent Files" })

  -- Snacks Picker: Search / Grep
  map("n", "<leader>fg", function() Snacks.picker.grep() end, { silent = true, desc = "Grep (project)" })
  map("n", "<leader>fG", function() Snacks.picker.grep_word() end, { silent = true, desc = "Grep Word Under Cursor" })
  map("v", "<leader>fG", function() Snacks.picker.grep_word() end, { silent = true, desc = "Grep Selection" })
  map("n", "<leader>fb", function() Snacks.picker.grep_buffers() end, { silent = true, desc = "Grep Open Buffers" })
  map("n", "<leader>f/", function() Snacks.picker.lines() end, { silent = true, desc = "Search Lines (current file)" })

  -- Snacks Picker: Buffers
  map("n", "<leader>fB", function() Snacks.picker.buffers() end, { silent = true, desc = "Buffers" })

  -- Snacks Picker: LSP / Symbols
  map("n", "<leader>fs", function() Snacks.picker.lsp_symbols() end, { silent = true, desc = "LSP Symbols" })
  map("n", "<leader>fS", function() Snacks.picker.lsp_workspace_symbols() end,
    { silent = true, desc = "LSP Workspace Symbols" })
  map("n", "<leader>fd", function() Snacks.picker.diagnostics() end, { silent = true, desc = "Diagnostics" })
  map("n", "<leader>fD", function() Snacks.picker.diagnostics_buffer() end,
    { silent = true, desc = "Buffer Diagnostics" })

  -- Snacks Picker: Git
  map("n", "<leader>gf", function() Snacks.picker.git_files() end, { silent = true, desc = "Git Files" })
  map("n", "<leader>gc", function() Snacks.picker.git_log() end, { silent = true, desc = "Git Log" })
  map("n", "<leader>gs", function() Snacks.picker.git_status() end, { silent = true, desc = "Git Status" })
  map("n", "<leader>gb", function() Snacks.picker.git_branches() end, { silent = true, desc = "Git Branches" })

  -- Snacks Picker: Misc
  map("n", "<leader>fk", function() Snacks.picker.keymaps() end, { silent = true, desc = "Keymaps" })
  map("n", "<leader>fc", function() Snacks.picker.commands() end, { silent = true, desc = "Commands" })
  map("n", "<leader>fh", function() Snacks.picker.help() end, { silent = true, desc = "Help Pages" })
  map("n", "<leader>fm", function() Snacks.picker.marks() end, { silent = true, desc = "Marks" })
  map("n", "<leader>fj", function() Snacks.picker.jumps() end, { silent = true, desc = "Jump List" })
  map("n", "<leader>fn", function() Snacks.picker.notifications() end, { silent = true, desc = "Notifications" })
  map("n", "<leader>ft", function() Snacks.picker.todo_comments() end, { silent = true, desc = "Todo Comments" })

  -- Dadbod
  map("n", "<leader>Db", "<cmd>DBUIToggle<CR>", { silent = true, desc = "Toggle DB UI" })
  map("n", "<leader>Da", "<cmd>DBUIAddConnection<CR>", { silent = true, desc = "Add DB Connection" })
  map("n", "<leader>Df", "<cmd>DBUIFindBuffer<CR>", { silent = true, desc = "Find DB Buffer" })
end
