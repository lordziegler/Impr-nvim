-- # ---------------------------------------
-- # imperator    completion: blink.cmp + LuaSnip
-- # Source:     ~/.config/nvim/lua/plugins/completion.lua
-- # ---------------------------------------
-- Note: BlinkCmp* highlight groups are defined in imperator/groups.lua

return {
  -- LuaSnip: snippet engine
  {
    "L3MON4D3/LuaSnip",
    version      = "v2.*",
    build        = "make install_jsregexp",
    dependencies = { "rafamadriz/friendly-snippets" },
    config       = function()
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },

  -- blink.cmp: fast, minimal completion
  {
    "saghen/blink.cmp",
    version      = "*",
    event        = "InsertEnter",
    dependencies = { "L3MON4D3/LuaSnip" },
    opts         = {
      keymap = {
        preset    = "default",
        ["<Tab>"]   = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<CR>"]    = { "accept", "fallback" },
        ["<C-e>"]   = { "hide", "fallback" },
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-d>"]   = { "scroll_documentation_down", "fallback" },
        ["<C-u>"]   = { "scroll_documentation_up", "fallback" },
      },
      appearance = {
        use_nvim_cmp_as_default = false,
        nerd_font_variant        = "mono",
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      snippets = { preset = "luasnip" },
      completion = {
        accept = {
          -- expand snippets on accept
          auto_brackets = { enabled = true },
        },
        documentation = {
          auto_show          = true,
          auto_show_delay_ms = 150,
          window = { border = "single" },
        },
        ghost_text = { enabled = true },
        menu = {
          border = "single",
          draw = {
            treesitter = { "lsp" },
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "kind" },
            },
          },
        },
      },
      signature = {
        enabled = true,
        window  = { border = "single" },
      },
    },
  },
}
