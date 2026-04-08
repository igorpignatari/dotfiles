return function(bufnr)
  local map = vim.keymap.set
  local opts = function(desc)
    return { buffer = bufnr, silent = true, desc = desc }
  end

  -- Navigation
  map("n", "gd", vim.lsp.buf.definition, opts("Go to Definition"))
  map("n", "gD", vim.lsp.buf.declaration, opts("Go to Declaration"))
  map("n", "gi", vim.lsp.buf.implementation, opts("Go to Implementation"))
  map("n", "gt", vim.lsp.buf.type_definition, opts("Go to Type Definition"))

  -- Native references with fallback
  map("n", "gr", vim.lsp.buf.references, opts("References"))

  -- Format (native)
  map("n", "<leader>lF", vim.lsp.buf.format, opts("Format"))
  --====================================== saga ================================================

  -- Saga: Hover
  map("n", "K", "<cmd>Lspsaga hover_doc<CR>", opts("Hover Doc"))
  map("n", "<leader>ls", "<cmd>Lspsaga signature_help<CR>", opts("Signature Help"))

  -- Saga: Actions
  map("n", "<leader>lr", "<cmd>Lspsaga rename<CR>", opts("Rename"))
  map("n", "<leader>lR", "<cmd>Lspsaga rename ++project<CR>", opts("Rename (project-wide)"))
  map("n", "<leader>la", "<cmd>Lspsaga code_action<CR>", opts("Code Action"))
  map("v", "<leader>la", "<cmd>Lspsaga code_action<CR>", opts("Code Action"))

  -- Saga: Diagnostics
  map("n", "<leader>ld", "<cmd>Lspsaga show_line_diagnostics<CR>", opts("Line Diagnostics"))
  map("n", "<leader>lD", "<cmd>Lspsaga show_buf_diagnostics<CR>", opts("Buffer Diagnostics"))
  map("n", "[d", function()
    vim.diagnostic.jump({ count = -1 })
  end, opts("Prev Diagnostic"))
  map("n", "]d", function()
    vim.diagnostic.jump({ count = 1 })
  end, opts("Next Diagnostic"))
  map("n", "[e", function()
    vim.diagnostic.jump({ count = -1, severity = vim.diagnostic.severity.ERROR })
  end, opts("Prev Error"))
  map("n", "]e", function()
    vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR })
  end, opts("Next Error"))

  -- Saga: Outline and Finder
  map("n", "<leader>lo", "<cmd>Lspsaga outline<CR>", opts("Outline"))
  map("n", "<leader>lf", "<cmd>Lspsaga finder<CR>", opts("LSP Finder (refs + def)"))
end
