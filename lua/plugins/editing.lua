-- # ---------------------------------------
-- # imperator    editing: autopairs + surround
-- # Source:     ~/.config/nvim/lua/plugins/editing.lua
-- # ---------------------------------------

return {
  -- auto-close brackets/quotes, TS-aware
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts  = {
      check_ts            = true,
      ts_config           = { lua = { "string" }, python = { "string" } },
      disable_filetype    = { "TelescopePrompt" },
      fast_wrap           = {
        map = "<M-e>",  -- Alt+e wraps next pair
      },
    },
  },

  -- surround: ys, cs, ds  (e.g. ysiw" cs"' ds()
  {
    "kylechui/nvim-surround",
    version = "*",
    event   = "VeryLazy",
    opts    = {},
  },
}
