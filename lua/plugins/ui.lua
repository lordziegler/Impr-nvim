-- # ---------------------------------------
-- # imperator    UI extras: todo-comments + trouble
-- # Source:     ~/.config/nvim/lua/plugins/ui.lua
-- # ---------------------------------------

return {
  -- highlight and search TODO / FIXME / HACK / NOTE / PERF
  {
    "folke/todo-comments.nvim",
    event        = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      signs    = false, -- keep signcolumn clean
      keywords = {
        FIX  = { icon = " ", color = "error",   alt = { "FIXME", "BUG", "ISSUE" } },
        TODO = { icon = " ", color = "info" },
        HACK = { icon = " ", color = "warning" },
        WARN = { icon = " ", color = "warning", alt = { "WARNING" } },
        PERF = { icon = " ", color = "hint",    alt = { "OPTIM" } },
        NOTE = { icon = " ", color = "hint",    alt = { "INFO" } },
      },
      highlight = {
        before        = "",
        keyword       = "bg",
        after         = "fg",
        pattern       = [[.*<(KEYWORDS)\s*:]],
        comments_only = true,
      },
    },
    keys = {
      { "]t",         function() require("todo-comments").jump_next() end, desc = "Next Todo" },
      { "[t",         function() require("todo-comments").jump_prev() end, desc = "Prev Todo" },
      { "<leader>ft", "<cmd>TodoSnacks<cr>",                               desc = "Find Todos" },
    },
  },

  -- pretty diagnostics / references / quickfix list
  {
    "folke/trouble.nvim",
    cmd  = "Trouble",
    opts = {
      modes = {
        lsp = {
          win = { position = "right" },
        },
      },
    },
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>",               desc = "Diagnostics" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",  desc = "Buffer Diagnostics" },
      { "<leader>xs", "<cmd>Trouble symbols toggle<cr>",                   desc = "Symbols" },
      { "<leader>xr", "<cmd>Trouble lsp toggle<cr>",                       desc = "LSP References" },
      { "<leader>xl", "<cmd>Trouble loclist toggle<cr>",                   desc = "Location List" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>",                    desc = "Quickfix List" },
      -- override [q / ]q to use trouble when it's open
      {
        "[q",
        function()
          if require("trouble").is_open() then
            require("trouble").prev({ skip_groups = true, jump = true })
          else
            local ok, err = pcall(vim.cmd.cprev)
            if not ok then vim.notify(err, vim.log.levels.ERROR) end
          end
        end,
        desc = "Prev Trouble/Quickfix",
      },
      {
        "]q",
        function()
          if require("trouble").is_open() then
            require("trouble").next({ skip_groups = true, jump = true })
          else
            local ok, err = pcall(vim.cmd.cnext)
            if not ok then vim.notify(err, vim.log.levels.ERROR) end
          end
        end,
        desc = "Next Trouble/Quickfix",
      },
    },
  },
}
