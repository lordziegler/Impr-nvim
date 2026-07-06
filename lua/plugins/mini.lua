-- # ---------------------------------------
-- # imperator    mini.nvim: ai + files + statusline + indentscope
-- # Source:     ~/.config/nvim/lua/plugins/mini.lua
-- # ---------------------------------------
-- Note: MiniFiles*, MiniStatusline*, MiniIndentscope* highlights in groups.lua

return {
  -- mini.ai: text objects (replaces nvim-treesitter-textobjects)
  -- uses vim.treesitter directly — no nvim-treesitter.configs dependency
  {
    "echasnovski/mini.ai",
    version = false,
    event   = "VeryLazy",
    config  = function()
      local ai   = require("mini.ai")
      local spec = ai.gen_spec.treesitter

      ai.setup({
        n_lines = 500,
        custom_textobjects = {
          -- f = function  → af / if
          f = spec({ a = "@function.outer", i = "@function.inner" }),
          -- c = class     → ac / ic
          c = spec({ a = "@class.outer",    i = "@class.inner" }),
          -- B = block     → aB / iB  (b is taken by brackets)
          B = spec({ a = "@block.outer",    i = "@block.inner" }),
          -- a = argument  → aa / ia  (built-in, no treesitter needed)
          a = ai.gen_spec.argument({ brackets = { "%b()" } }),
        },
      })
    end,
  },


  -- floating file explorer (column-based, fast)
  {
    "echasnovski/mini.files",
    version = false,
    keys = {
      {
        "<leader>e",
        function()
          local buf_path = vim.api.nvim_buf_get_name(0)
          local path     = buf_path ~= "" and buf_path or vim.uv.cwd()
          require("mini.files").open(path)
        end,
        desc = "File Explorer (file dir)",
      },
      {
        "<leader>E",
        function() require("mini.files").open(vim.uv.cwd()) end,
        desc = "File Explorer (cwd)",
      },
    },
    opts = {
      windows = {
        preview       = true,
        width_focus   = 30,
        width_preview = 50,
      },
      options = {
        use_as_default_explorer = false, -- keep netrw for remote paths
      },
    },
  },

  -- lightweight global statusline
  {
    "echasnovski/mini.statusline",
    version = false,
    event   = "VeryLazy",
    opts    = {
      use_icons = true,
      content   = {
        active = function()
          local sl  = require("mini.statusline")
          local mode, mode_hl = sl.section_mode({ trunc_width = 120 })
          local git           = sl.section_git({ trunc_width = 75 })
          local diagnostics   = sl.section_diagnostics({ trunc_width = 75 })
          local filename      = sl.section_filename({ trunc_width = 140 })
          local fileinfo      = sl.section_fileinfo({ trunc_width = 120 })
          local location      = sl.section_location({ trunc_width = 75 })
          return sl.combine_groups({
            { hl = mode_hl,                   strings = { mode } },
            { hl = "MiniStatuslineDevinfo",   strings = { git, diagnostics } },
            "%<",
            { hl = "MiniStatuslineFilename",  strings = { filename } },
            "%=",
            { hl = "MiniStatuslineFileinfo",  strings = { fileinfo } },
            { hl = mode_hl,                   strings = { location } },
          })
        end,
      },
    },
  },

  -- active indent scope highlight (complements snacks.indent guides)
  {
    "echasnovski/mini.indentscope",
    version = false,
    event   = { "BufReadPost", "BufNewFile" },
    -- init runs before load: only set autocmd here, no require()
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern  = { "help", "dashboard", "lazy", "mason", "trouble",
                     "terminal", "toggleterm", "notify", "snacks_notif" },
        callback = function()
          vim.b.miniindentscope_disable = true
        end,
      })
    end,
    -- config runs after load: safe to require() here
    config = function()
      require("mini.indentscope").setup({
        symbol  = "│",
        options = { try_as_border = true },
        draw    = { animation = require("mini.indentscope").gen_animation.none() },
      })
    end,
  },
}
