return function()
  local map = vim.keymap.set

  -- DAP: controle do debug
  map("n", "<leader>dc", function() require("dap").continue() end, { silent = true, desc = "Continue" })
  map("n", "<leader>do", function() require("dap").step_over() end, { silent = true, desc = "Step Over" })
  map("n", "<leader>di", function() require("dap").step_into() end, { silent = true, desc = "Step Into" })
  map("n", "<leader>dO", function() require("dap").step_out() end, { silent = true, desc = "Step Out" })
  map("n", "<leader>dq", function() require("dap").terminate() end, { silent = true, desc = "Terminate" })
  map("n", "<leader>dr", function() require("dap").restart() end, { silent = true, desc = "Restart" })

  -- DAP: breakpoints
  map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { silent = true, desc = "Toggle Breakpoint" })
  map("n", "<leader>dB", function()
    require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
  end, { silent = true, desc = "Conditional Breakpoint" })
  map("n", "<leader>dl", function()
    require("dap").set_breakpoint(nil, nil, vim.fn.input("Log point message: "))
  end, { silent = true, desc = "Log Point" })
  map("n", "<leader>dC", function() require("dap").clear_breakpoints() end, { silent = true, desc = "Clear Breakpoints" })

  -- DAP: UI
  map("n", "<leader>du", function() require("dapui").toggle() end, { silent = true, desc = "Toggle UI" })
  map("n", "<leader>de", function() require("dapui").eval() end, { silent = true, desc = "Eval Expression" })
  map("v", "<leader>de", function() require("dapui").eval() end, { silent = true, desc = "Eval Selection" })

  -- DAP: REPL
  map("n", "<leader>dR", function() require("dap").repl.open() end, { silent = true, desc = "Open REPL" })

  -- Neotest
  map("n", "<leader>tn", function() require("neotest").run.run() end, { silent = true, desc = "Run Nearest Test" })
  map("n", "<leader>tl", function() require("neotest").run.run_last() end, { silent = true, desc = "Run last" })
  map("n", "<leader>tt", function() require("neotest").run.run(vim.fn.expand("%")) end,
    { silent = true, desc = "Run File" })
  map("n", "<leader>ta", function() require("neotest").run.run(vim.fn.getcwd()) end,
    { silent = true, desc = "Run All Tests" })
  map("n", "<leader>ts", function() require("neotest").summary.toggle() end, { silent = true, desc = "Toggle Summary" })
  map("n", "<leader>to", function() require("neotest").output.open({ enter = true }) end,
    { silent = true, desc = "Show Output" })
  map("n", "<leader>tO", function() require("neotest").output_panel.toggle() end,
    { silent = true, desc = "Toggle Output Panel" })
  map("n", "<leader>tq", function() require("neotest").run.stop() end, { silent = true, desc = "Stop Test" })
  -- debug o teste mais proximo com DAP
  map("n", "<leader>td", function() require("neotest").run.run({ strategy = "dap" }) end,
    { silent = true, desc = "Debug Nearest Test" })

  -- navegacao entre testes
  map("n", "]T", function() require("neotest").jump.next({ status = "failed" }) end,
    { silent = true, desc = "Next Failed Test" })
  map("n", "[T", function() require("neotest").jump.prev({ status = "failed" }) end,
    { silent = true, desc = "Prev Failed Test" })
end
