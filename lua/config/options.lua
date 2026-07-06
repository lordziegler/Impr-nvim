-- # ---------------------------------------
-- # imperator    core Neovim options
-- # Source:     ~/.config/nvim/lua/config/options.lua
-- # ---------------------------------------

local opt = vim.opt

-- line numbers
opt.number         = true
opt.relativenumber = true

-- indentation
opt.tabstop     = 2
opt.softtabstop = 2
opt.shiftwidth  = 2
opt.expandtab   = true
opt.smartindent = true

-- search
opt.ignorecase = true
opt.smartcase  = true
opt.hlsearch   = true

-- UI
opt.cursorline  = true
opt.signcolumn  = "yes"
opt.scrolloff   = 8
opt.sidescrolloff = 8
opt.wrap        = false
opt.splitbelow  = true
opt.splitright  = true
opt.showmode    = false  -- shown by mini.statusline
opt.laststatus  = 3     -- global statusline

-- files
opt.undofile  = true
opt.backup    = false
opt.swapfile  = false
opt.updatetime = 200
opt.timeoutlen = 400

-- completion popup
opt.completeopt = { "menu", "menuone", "noselect" }
opt.pumheight   = 12

-- clipboard (requires xclip/wl-clipboard on Linux)
opt.clipboard = "unnamedplus"

-- folds via treesitter (disabled by default on open)
opt.foldmethod = "expr"
opt.foldexpr   = "v:lua.vim.treesitter.foldexpr()"
opt.foldenable = false
opt.foldlevel  = 99

-- Neovim 0.10+
opt.smoothscroll = true
opt.pumblend     = 0
opt.winblend     = 0

-- virtual chars
opt.list = true
opt.listchars = { tab = "→ ", trail = "·", nbsp = "␣" }

-- reduce noise
opt.shortmess:append("WIcC")
