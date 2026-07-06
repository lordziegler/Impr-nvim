-- # ---------------------------------------
-- # imperator    CRT amber neovim config
-- # Source:     ~/.config/nvim/init.lua
-- # ---------------------------------------

-- leader must be set before lazy loads any plugin
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- core options and keymaps (load before plugins)
require("config.options")
require("config.keymaps")

-- lazy.nvim bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { import = "plugins" },
  },
  install = { colorscheme = { "imperator" } },
  checker = { enabled = false },
  performance = {
    rtp = {
      -- disable built-ins we don't use
      disabled_plugins = {
        "gzip", "matchit", "matchparen", "netrwPlugin",
        "tarPlugin", "tohtml", "tutor", "zipPlugin",
      },
    },
  },
})
