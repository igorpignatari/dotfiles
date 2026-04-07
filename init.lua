-- Bootstrap lazy
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("lazy").setup({
  { import = "plugins.lsp" },
  { import = "plugins.dap" },
  { import = "plugins.editor" },
  { import = "plugins.coding" },
  { import = "plugins.ui" },
}, {
  checker = { enabled = true, notify = false },
  change_detection = { notify = false },
})

require("core.autocmds")
require("core.options")
require("core.keymaps")()
require("domains.ui.keymaps")()
require("domains.editor.keymaps")()
require("domains.coding.keymaps")()
require("domains.dap.keymaps")()
