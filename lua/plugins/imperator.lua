-- # ---------------------------------------
-- # imperator    CRT amber theme plugin for neovim
-- # Source:     ~/.config/nvim/lua/plugins/imperator.lua
-- # ---------------------------------------

return {
  name = "imperator",
  dir = vim.fn.stdpath("config") .. "/lua/imperator",
  lazy = false,
  priority = 1000,
  config = function()
    require("imperator").setup({})
    require("imperator").load()
  end,
}
