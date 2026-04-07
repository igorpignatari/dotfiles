return function()
  local map = vim.keymap.set

  -- -- Better window navigation
  map("n", "<C-h>", "<C-w>h", { silent = true })
  map("n", "<C-j>", "<C-w>j", { silent = true })
  map("n", "<C-k>", "<C-w>k", { silent = true })
  map("n", "<C-l>", "<C-w>l", { silent = true })

  -- -- Move line or visually selected block - alt+j/k
  map("i", "<A-j>", "<Esc>:m .+1<CR>==g1", { silent = true })
  map("i", "<A-k>", "<Esc>:m .-2<CR>==g1", { silent = true })
  map("v", "<A-j>", ":m '>+1<CR>gv=gv", { silent = true })
  map("v", "<A-k>", ":m '<-2<CR>gv=gv", { silent = true })
  map("n", "<A-j>", ":m .+1<CR>==", { silent = true })
  map("n", "<A-k>", ":m .-2<CR>==", { silent = true })

  -- -- Resize with arrows
  map("n", "<C-Up>", ":resize -2<CR>", { silent = true })
  map("n", "<C-Down>", ":resize +2<CR>", { silent = true })
  map("n", "<C-Left>", ":vertical resize -2<CR>", { silent = true })
  map("n", "<C-Right>", ":vertical resize +2<CR>", { silent = true })
  --
  -- -- -- Go to explore
  -- map("n", "<leader>se", vim.cmd.Ex(), { silent = true, desc = "go to explore" })

  -- -- Paste over currently selected text
  map("x", "<leader>cP", [["_dP]])

  -- -- Delete to void
  map({ "n", "v" }, "<leader>cd", [["_d]], { silent = true, desc = "Delete" })

  -- yank to clipboard
  map({ "n", "v" }, "<leader>cy", '"+y', { desc = "Yank to clipboard" })

  -- paste from clipboard
  map({ "n", "v" }, "<leader>cp", '"+p', { desc = "Paste from clipboard" })

  -- -- Clear highlights
  map("n", "<leader>H", "<cmd>nohlsearch<CR>", { silent = true, desc = "clear highlight" })
  --
  -- -- Enable Folder
  map("n", "<leader>z", "za", { silent = true, desc = "Folder" })

  -- -- Search
  map("n", "n", "nzzzv", { silent = true, desc = "Search" })
  map("n", "N", "Nzzzv", { silent = true, desc = "Search" })

  -- -- New tab
  map("n", "<leader>St", ":tabedit", { silent = true, desc = "New Tab" })

  -- -- Split window
  map("n", "<leader>Sh", ":split<Return><C-w>w", { silent = true, desc = "Horizontal Split" })
  map("n", "<leader>Sv", ":vsplit<Return><C-w>w", { silent = true, desc = "Vertical Split" })

  -- --normal mode in terminal
  map("t", "<Esc>", "<C-\\><C-n>")
end
