# Neovim Config — From Scratch

> Personal Neovim configuration built from scratch with `init.lua`, no distros.
> Focused on web development (TypeScript) and backend (C#, Python).

---

## 📁 Folder Structure

```
~/.config/new_nvim/
├── init.lua
├── ftplugin/
│   ├── typescript.lua
│   ├── javascript.lua
│   ├── cs.lua
│   ├── python.lua
│   ├── html.lua
│   ├── css.lua
│   ├── lua.lua
│   └── markdown.lua
└── lua/
    ├── core/
    │   ├── options.lua
    │   ├── keymaps.lua
    │   └── autocmds.lua
    ├── plugins/
    │   ├── ui/
    │   │   ├── tokyonight.lua
    │   │   ├── noice.lua
    │   │   ├── snacks.lua
    │   │   ├── lualine.lua
    │   │   ├── bufferline.lua
    │   │   ├── which-key.lua
    │   │   ├── indent-blanket.lua
    │   │   └── colors.lua
    │   ├── coding/
    │   │   ├── supermarven.lua
    │   │   ├── codeium.lua
    │   │   ├── gitsigns.lua
    │   │   ├── mini.lua
    │   │   ├── hop.lua
    │   │   ├── vim-visual-multi.lua
    │   │   ├── illuminate.lua
    │   │   ├── spectre.lua
    │   │   ├── trouble.lua
    │   │   └── todo-comments.lua
    │   ├── editor/
    │   │   ├── conform.lua
    │   │   ├── nvim-lint.lua
    │   │   ├── fzf.lua
    │   │   └── dadbod.lua
    │   ├── lsp/
    │   │   ├── mason.lua
    │   │   ├── lspconfig.lua
    │   │   ├── blink.lua
    │   │   ├── treesitter.lua
    │   │   └── saga.lua
    │   └── dap/
    │       ├── nvim-dap.lua
    │       ├── dap-adapters.lua
    │       └── neotest.lua
    └── domains/
        ├── lsp/
        │   └── keymaps.lua
        ├── ui/
        │   └── keymaps.lua
        ├── editor/
        │   └── keymaps.lua
        ├── coding/
        │   └── keymaps.lua
        └── dap/
            └── keymaps.lua
```

---

## ⚙️ Core

- [x] `init.lua` — entry point, loads core and plugins via lazy.nvim
- [x] `core/options.lua` — general settings + diagnostic config with icons
- [x] `core/keymaps.lua` — global keymaps (window nav, clipboard, splits, etc.)
- [x] `core/autocmds.lua` — yank highlight, close with q, last cursor position, trailing whitespace, no auto comment

---

## 📦 Plugin Manager

- [x] **[lazy.nvim](https://github.com/folke/lazy.nvim)** — plugin manager with auto-import from `plugins/` subfolders

---

## 🎨 UI (`lua/plugins/ui/`)

| Status | Plugin | Description |
|--------|--------|-------------|
| [x] | [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) | Colorscheme — `night` variant with custom vibrant colors |
| [x] | [noice.nvim](https://github.com/folke/noice.nvim) | UI for cmdline, messages and popups |
| [x] | [snacks.nvim](https://github.com/folke/snacks.nvim) | Dashboard, terminal (`<C-q>`), notifications, bigfile, bufdelete, picker, explorer |
| [x] | [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Buffer tabs — `<Tab>` / `<S-Tab>` to cycle |
| [x] | [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline with mode icons, git branch, diff, blame, LSP, diagnostics |
| [x] | [which-key.nvim](https://github.com/folke/which-key.nvim) | Keymap popup helper with groups |
| [x] | [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim) | Indentation guides |
| [x] | [ccc.nvim](https://github.com/uga-rosa/ccc.nvim) | Color picker (`<leader>uC`) |
| [x] | [tailwindcss-colorizer-cmp](https://github.com/roobert/tailwindcss-colorizer-cmp.nvim) | Tailwind color preview in autocomplete |

---

## 🔧 LSP (`lua/plugins/lsp/`)

| Status | Plugin | Description |
|--------|--------|-------------|
| [x] | [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP configuration using new `vim.lsp.config` API |
| [x] | [mason.nvim](https://github.com/williamboman/mason.nvim) | LSP/DAP/linter/formatter installer |
| [x] | [mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim) | Bridge between mason and lspconfig |
| [x] | [blink.cmp](https://github.com/saghen/blink.cmp) | Autocomplete — `<Tab>` / `<CR>` to accept, `<C-j/k>` to navigate |
| [x] | [lspsaga.nvim](https://github.com/nvimdev/lspsaga.nvim) | Enhanced LSP UI — hover, rename, code actions, outline, diagnostics |
| [x] | [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Treesitter integration |
| [x] | [lazydev.nvim](https://github.com/folke/lazydev.nvim) | Lua LSP for Neovim config development |
| [x] | [SchemaStore.nvim](https://github.com/b0o/SchemaStore.nvim) | JSON schemas for jsonls |

### LSP Servers (via Mason)

| Server | Language |
|--------|----------|
| `ts_ls` | TypeScript / JavaScript |
| `omnisharp` | C# |
| `pyright` | Python |
| `lua_ls` | Lua |
| `html` | HTML |
| `cssls` | CSS |
| `tailwindcss` | Tailwind CSS |
| `jsonls` | JSON |
| `marksman` | Markdown |

### LSP Keymaps (`domains/lsp/keymaps.lua`)

| Keymap | Action |
|--------|--------|
| `gd` | Go to Definition |
| `gD` | Go to Declaration |
| `gi` | Go to Implementation |
| `gt` | Go to Type Definition |
| `gr` | References |
| `K` | Hover Doc (Saga) |
| `<leader>ls` | Signature Help (Saga) |
| `<leader>lr` | Rename (Saga) |
| `<leader>lR` | Rename project-wide (Saga) |
| `<leader>la` | Code Action (Saga) |
| `<leader>ld` | Line Diagnostics (Saga) |
| `<leader>lD` | Buffer Diagnostics (Saga) |
| `<leader>lo` | Outline (Saga) |
| `<leader>lf` | LSP Finder (Saga) |
| `<leader>lF` | Format (native) |
| `[d` / `]d` | Prev / Next Diagnostic |
| `[e` / `]e` | Prev / Next Error |

---

## ✏️ Editor (`lua/plugins/editor/`)

| Status | Plugin | Description |
|--------|--------|-------------|
| [x] | [conform.nvim](https://github.com/stevearc/conform.nvim) | Formatter — auto format on save, biome priority |
| [x] | [nvim-lint](https://github.com/mfussenegger/nvim-lint) | Linter — biome if `biome.json` exists, else eslint_d |
| [x] | [fzf-lua](https://github.com/ibhagwan/fzf-lua) | fzf backend for snacks.picker |
| [x] | [vim-dadbod](https://github.com/tpope/vim-dadbod) + [vim-dadbod-ui](https://github.com/kristijanhusak/vim-dadbod-ui) | Database client UI |

### Formatters (via Mason)

| Formatter | Language |
|-----------|----------|
| `biome` | TS, JS, JSON (priority if `biome.json` exists) |
| `prettier` | TS, JS, HTML, CSS, Markdown, YAML (fallback) |
| `black` | Python |
| `csharpier` | C# |
| `stylua` | Lua |

### Linters (via Mason)

| Linter | Language |
|--------|----------|
| `biomejs` | TS, JS, JSON (if `biome.json` exists) |
| `eslint_d` | TS, JS (fallback) |
| `ruff` | Python |
| `markdownlint` | Markdown |

### Editor Keymaps (`domains/editor/keymaps.lua`)

| Keymap | Action |
|--------|--------|
| `<leader>cf` | Format file / selection |
| `<leader>ff` | Find Files |
| `<leader>fF` | Find Files (current dir) |
| `<leader>fr` | Recent Files |
| `<leader>fg` | Grep (project) |
| `<leader>fG` | Grep word / selection |
| `<leader>fb` | Grep open buffers |
| `<leader>f/` | Search lines (current file) |
| `<leader>fB` | Buffers |
| `<leader>fs` | LSP Symbols |
| `<leader>fS` | LSP Workspace Symbols |
| `<leader>fd` | Diagnostics |
| `<leader>fD` | Buffer Diagnostics |
| `<leader>gf` | Git Files |
| `<leader>gc` | Git Log |
| `<leader>gs` | Git Status |
| `<leader>gb` | Git Branches |
| `<leader>fk` | Keymaps |
| `<leader>fc` | Commands |
| `<leader>fh` | Help Pages |
| `<leader>fm` | Marks |
| `<leader>fj` | Jump List |
| `<leader>fn` | Notifications |
| `<leader>ft` | Todo Comments |
| `<leader>Db` | Toggle DB UI |
| `<leader>Da` | Add DB Connection |
| `<leader>Df` | Find DB Buffer |

---

## 💻 Coding (`lua/plugins/coding/`)

| Status | Plugin | Description |
|--------|--------|-------------|
| [x] | [supermaven-nvim](https://github.com/supermaven-inc/supermaven-nvim) | AI autocomplete — `<Tab>` accept, `<C-j>` accept word, `<C-]>` clear |
| [x] | [codeium.nvim](https://github.com/Exafunction/codeium.nvim) | AI autocomplete alternative — `<M-x>` accept |
| [x] | [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git signs in gutter + hunk operations |
| [x] | [mini.nvim](https://github.com/echasnovski/mini.nvim) | `mini.ai`, `mini.pairs`, `mini.surround`, `mini.git` |
| [x] | [hop.nvim](https://github.com/phaazon/hop.nvim) | Fast cursor movement |
| [x] | [vim-visual-multi](https://github.com/mg979/vim-visual-multi) | Multiple cursors |
| [x] | [vim-illuminate](https://github.com/RRethy/vim-illuminate) | Highlight word under cursor |
| [x] | [nvim-spectre](https://github.com/nvim-pack/nvim-spectre) | Project-wide search & replace |
| [x] | [trouble.nvim](https://github.com/folke/trouble.nvim) | Diagnostics, references, quickfix list |
| [x] | [todo-comments.nvim](https://github.com/folke/todo-comments.nvim) | Highlight and navigate TODO/FIXME/HACK comments |

### Coding Keymaps (`domains/coding/keymaps.lua`)

| Keymap | Action |
|--------|--------|
| `<leader>hw` | Hop Word |
| `<leader>hl` | Hop Line |
| `<leader>hc` | Hop Char |
| `<leader>hh` | Hop 2 Chars |
| `<leader>hp` | Hop Pattern |
| `]h` / `[h` | Next / Prev Git Hunk |
| `<leader>gs` | Stage Hunk |
| `<leader>gS` | Stage Buffer |
| `<leader>gu` | Undo Stage Hunk |
| `<leader>gr` | Reset Hunk |
| `<leader>gR` | Reset Buffer |
| `<leader>gp` | Preview Hunk |
| `<leader>gB` | Blame Line |
| `<leader>gd` | Diff This |
| `<leader>sr` | Search & Replace (project) |
| `<leader>sR` | Search & Replace (word / selection) |
| `<leader>xx` | Diagnostics (Trouble) |
| `<leader>xX` | Buffer Diagnostics (Trouble) |
| `<leader>xl` | Location List (Trouble) |
| `<leader>xq` | Quickfix List (Trouble) |
| `<leader>xr` | LSP References (Trouble) |
| `<leader>xt` | Todo List (Trouble) |
| `]t` / `[t` | Next / Prev Todo |

---

## 🐛 DAP (`lua/plugins/dap/`)

| Status | Plugin | Description |
|--------|--------|-------------|
| [x] | [nvim-dap](https://github.com/mfussenegger/nvim-dap) | Debug Adapter Protocol client |
| [x] | [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui) | DAP UI — opens/closes automatically |
| [x] | [nvim-dap-virtual-text](https://github.com/theHamsta/nvim-dap-virtual-text) | Variable values inline |
| [x] | [vscode-js-debug](https://github.com/microsoft/vscode-js-debug) | JS/TS debug adapter |
| [x] | [nvim-dap-vscode-js](https://github.com/mxsdev/nvim-dap-vscode-js) | Bridge for vscode-js-debug |
| [x] | [nvim-dap-python](https://github.com/mfussenegger/nvim-dap-python) | Python debug adapter (debugpy via Mason) |
| [x] | [neotest](https://github.com/nvim-neotest/neotest) | Test runner framework |
| [x] | [neotest-jest](https://github.com/nvim-neotest/neotest-jest) | Jest adapter |
| [x] | [neotest-python](https://github.com/nvim-neotest/neotest-python) | pytest adapter |
| [x] | [neotest-dotnet](https://github.com/Issafalcon/neotest-dotnet) | .NET adapter |

### DAP Adapters

| Adapter | Language |
|---------|----------|
| `pwa-node` | TypeScript / JavaScript (Node) |
| `pwa-chrome` | TypeScript / JavaScript (Chrome) |
| `debugpy` | Python |

### DAP Keymaps (`domains/dap/keymaps.lua`)

| Keymap | Action |
|--------|--------|
| `<leader>dc` | Continue |
| `<leader>do` | Step Over |
| `<leader>di` | Step Into |
| `<leader>dO` | Step Out |
| `<leader>dq` | Terminate |
| `<leader>dr` | Restart |
| `<leader>db` | Toggle Breakpoint |
| `<leader>dB` | Conditional Breakpoint |
| `<leader>dl` | Log Point |
| `<leader>dC` | Clear Breakpoints |
| `<leader>du` | Toggle DAP UI |
| `<leader>de` | Eval Expression / Selection |
| `<leader>dR` | Open REPL |
| `<leader>tn` | Run Nearest Test |
| `<leader>tt` | Run File Tests |
| `<leader>ta` | Run All Tests |
| `<leader>tl` | Run Last Test |
| `<leader>ts` | Toggle Summary |
| `<leader>to` | Show Output |
| `<leader>tO` | Toggle Output Panel |
| `<leader>tq` | Stop Test |
| `<leader>td` | Debug Nearest Test |
| `]T` / `[T` | Next / Prev Failed Test |

---

## ⌨️ Global Keymaps (`core/keymaps.lua`)

| Keymap | Action |
|--------|--------|
| `<C-h/j/k/l>` | Window navigation |
| `<A-j/k>` | Move line up/down |
| `<C-Up/Down/Left/Right>` | Resize window |
| `<leader>cy` | Yank to clipboard |
| `<leader>cp` | Paste from clipboard |
| `<leader>cP` | Paste over selection (void register) |
| `<leader>cd` | Delete to void register |
| `<leader>H` | Clear search highlight |
| `<leader>z` | Toggle fold |
| `n` / `N` | Search (centered) |
| `<leader>Sh` | Horizontal split |
| `<leader>Sv` | Vertical split |
| `<leader>St` | New tab |

### UI Keymaps (`domains/ui/keymaps.lua`)

| Keymap | Action |
|--------|--------|
| `<C-q>` | Toggle terminal |
| `<leader>un` | Notification history |
| `<leader>ud` | Dismiss notifications |
| `<leader>bd` | Delete buffer |
| `<leader>bD` | Delete all buffers |
| `<leader>e` | File explorer |
| `<Tab>` | Next buffer |
| `<S-Tab>` | Prev buffer |
| `<leader>bp` | Pin buffer |
| `<leader>bP` | Close unpinned buffers |
| `<leader>uC` | Color picker |

---

## 🔁 Switching Between Configs

```bash
# ~/.bashrc or ~/.zshrc
alias nvim-old='NVIM_APPNAME=nvim nvim'
alias nvim-new='NVIM_APPNAME=new_nvim nvim'

# Interactive selector with fzf
function nvims() {
  local config=$(printf "nvim\nnew_nvim" | fzf --prompt="Neovim Config: ")
  if [ -n "$config" ]; then
    NVIM_APPNAME="$config" nvim "$@"
  fi
}
```

---

## ✅ Setup Checklist

### Dependencies
- [ ] Neovim >= 0.13
- [ ] Node.js + npm (for TypeScript LSP, Jest, tree-sitter-cli)
- [ ] Python 3 + pip (for Python LSP and debugpy)
- [ ] .NET SDK (for C# / OmniSharp)
- [ ] `fzf` installed (`npm install -g fzf` or via apt)
- [ ] `tree-sitter-cli` (`npm install -g tree-sitter-cli`)
- [ ] A Nerd Font installed and set in your terminal
- [ ] `xclip` or `xsel` for clipboard support on Linux

### First Run
- [ ] Open Neovim — lazy.nvim will auto-install all plugins
- [ ] Run `:Mason` and install LSP servers, formatters and linters
- [ ] Run `:TSInstall typescript javascript tsx lua python c_sharp html css`
- [ ] Authenticate Supermaven: `:SupermavenUseFree` or `:SupermavenUseProAccount`
- [ ] Authenticate Codeium: `:Codeium Auth`
- [ ] Run `:checkhealth` to verify everything is working

