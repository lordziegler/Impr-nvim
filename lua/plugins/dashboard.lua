-- # ---------------------------------------
-- # imperator    snacks.nvim config
-- # Source:     ~/.config/nvim/lua/plugins/dashboard.lua
-- # ---------------------------------------

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    -- performance: disable heavy features for large files
    bigfile = { enabled = true },

    -- replace vim.notify with a styled float
    notifier = {
      enabled = true,
      timeout = 3000,
      style = "compact",
    },

    -- fast file open (skips slow plugins on initial load)
    quickfile = { enabled = true },

    -- custom statuscolumn (line numbers + signs + folds)
    statuscolumn = { enabled = true },

    -- highlight all references to word under cursor via LSP
    words = { enabled = true },

    -- indent guides (replaces indent-blankline)
    indent = {
      enabled = true,
      animate = { enabled = false },
      char = "│",
      scope = { enabled = false }, -- handled by mini.indentscope
    },

    -- lazygit float
    lazygit = { enabled = true },

    -- picker (replaces Telescope)
    picker = {
      backdrop = false,
    },

    -- dashboard
    dashboard = {
      preset = {
        -- use snacks.picker directly instead of LazyVim.pick
        pick = function(cmd, opts)
          if Snacks.picker[cmd] then
            Snacks.picker[cmd](opts or {})
          end
        end,
        header = [[

 ███▄ ▄███▓▓█████  ██▓    ▄▄▄       ███▄    █   ▄████ ▓█████
▓██▒▀█▀ ██▒▓█   ▀ ▓██▒   ▒████▄     ██ ▀█   █  ██▒ ▀█▒▓█   ▀
▓██    ▓██░▒███   ▒██░   ▒██  ▀█▄  ▓██  ▀█ ██▒▒██░▄▄▄░▒███
▒██    ▒██ ▒▓█  ▄ ▒██░   ░██▄▄▄▄██ ▓██▒  ▐▌██▒░▓█  ██▓▒▓█  ▄
▒██▒   ░██▒░▒████▒░██████▒▓█   ▓██▒▒██░   ▓██░░▒▓███▀▒░▒████▒
░ ▒░   ░  ░░░ ▒░ ░░ ▒░▓  ░▒▒   ▓▒█░░ ▒░   ▒ ▒  ░▒   ▒ ░░ ▒░ ░
░  ░      ░ ░ ░  ░░ ░ ▒  ░ ▒   ▒▒ ░░ ░░   ░ ▒░  ░   ░  ░ ░  ░
░      ░      ░     ░ ░    ░   ▒      ░   ░ ░ ░ ░   ░    ░
       ░      ░  ░    ░  ░     ░  ░         ░       ░    ░  ░

]],
        keys = {
          { icon = " ", key = "f", desc = "Find File",    action = function() Snacks.picker.files() end },
          { icon = " ", key = "n", desc = "New File",     action = ":ene | startinsert" },
          { icon = " ", key = "g", desc = "Find Text",    action = function() Snacks.picker.grep() end },
          { icon = " ", key = "r", desc = "Recent Files", action = function() Snacks.picker.recent() end },
          {
            icon = " ",
            key = "c",
            desc = "Config",
            action = function()
              Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
            end,
          },
          { icon = " ", key = "s", desc = "Restore Session", section = "session" },
          { icon = "󰒲 ", key = "l", desc = "Lazy",           action = ":Lazy" },
          { icon = " ", key = "q", desc = "Quit",            action = ":qa" },
        },
      },
    },
  },
}
