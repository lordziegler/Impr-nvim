-- # ---------------------------------------
-- # imperator    formatting + linting
-- # Source:     ~/.config/nvim/lua/plugins/formatting.lua
-- # ---------------------------------------
-- Formatters / linters must be installed separately (via mason or system).
-- Quick install: :MasonInstall stylua ruff shfmt prettier

return {
  -- conform.nvim: async formatter, runs on save
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd   = "ConformInfo",
    keys  = {
      {
        "<leader>cf",
        function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
        desc = "Format Buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        lua        = { "stylua" },
        python     = { "ruff_format", "black", stop_after_first = true },
        sh         = { "shfmt" },
        bash       = { "shfmt" },
        json       = { "prettier" },
        jsonc      = { "prettier" },
        yaml       = { "prettier" },
        markdown   = { "prettier" },
        toml       = { "taplo" },
      },
      -- format on save; skip if no formatter found (no error noise)
      format_on_save = function(bufnr)
        -- disable auto-format for specific filetypes
        local no_autoformat = { "markdown" }
        if vim.tbl_contains(no_autoformat, vim.bo[bufnr].filetype) then
          return nil
        end
        return { timeout_ms = 500, lsp_format = "fallback" }
      end,
    },
  },

  -- nvim-lint: async linter, runs on buffer events
  {
    "mfussenegger/nvim-lint",
    event  = { "BufReadPost", "BufNewFile" },
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        python = { "ruff" },
        sh     = { "shellcheck" },
        bash   = { "shellcheck" },
        lua    = { "luacheck" },
      }

      -- run linter after write or leaving insert
      vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave", "BufReadPost" }, {
        group    = vim.api.nvim_create_augroup("imperator_lint", { clear = true }),
        callback = function()
          -- only lint if we have a linter for this filetype
          local ft = vim.bo.filetype
          if lint.linters_by_ft[ft] then
            lint.try_lint()
          end
        end,
      })
    end,
  },
}
