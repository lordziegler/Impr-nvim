-- # ---------------------------------------
-- # imperator    navigation: flash + which-key
-- # Source:     ~/.config/nvim/lua/plugins/navigation.lua
-- # ---------------------------------------
-- Note: FlashLabel highlight is defined in imperator/groups.lua

return {
  -- flash: jump to any position by label (s/S)
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts  = {
      search = { multi_window = true },
      label  = { rainbow = { enabled = false } },
      modes  = {
        -- don't override f/t/F/T to keep default char motion
        char = { enabled = false },
      },
    },
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end,              desc = "Flash Jump" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end,        desc = "Flash Treesitter" },
      { "r", mode = "o",               function() require("flash").remote() end,            desc = "Flash Remote" },
      { "R", mode = { "o", "x" },      function() require("flash").treesitter_search() end, desc = "Flash TS Search" },
    },
  },

  -- which-key: shows pending keymap hints
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts  = {
      preset = "helix",
      delay  = 500,
      icons  = { mappings = false }, -- no nerd-font icons in hints
      spec   = {
        -- group labels
        { "<leader>b",  group = "buffer" },
        { "<leader>c",  group = "code / lsp" },
        { "<leader>f",  group = "find (picker)" },
        { "<leader>g",  group = "git" },
        { "<leader>h",  group = "hunks" },
        { "<leader>s",  group = "swap" },
        { "<leader>t",  group = "todo" },
        { "<leader>u",  group = "ui / utils" },
        { "<leader>x",  group = "trouble / diagnostics" },
        { "]",          group = "next" },
        { "[",          group = "prev" },
        { "g",          group = "goto" },
      },
    },
  },
}
