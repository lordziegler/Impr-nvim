-- # ---------------------------------------
-- # imperator    treesitter: parser manager + built-in highlight
-- # Source:     ~/.config/nvim/lua/plugins/treesitter.lua
-- # ---------------------------------------
-- nvim-treesitter v1.0 removed nvim-treesitter.configs.
-- Highlight via vim.treesitter.start() (Neovim 0.10+ built-in).
-- Text objects via mini.ai (see mini.lua).
--
-- Install parsers manually: :TSInstall lua python bash markdown ...
-- Requires tree-sitter-cli for building: sudo pacman -S tree-sitter-cli
-- or: yay -S tree-sitter-cli

return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      -- start treesitter highlight per buffer (Neovim 0.10+ built-in)
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("imperator_ts_highlight", { clear = true }),
        callback = function(ev)
          pcall(vim.treesitter.start, ev.buf)
        end,
      })

      -- treesitter indent: only set if parser is available for this buffer
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("imperator_ts_indent", { clear = true }),
        callback = function()
          if pcall(vim.treesitter.get_parser, 0) then
            vim.opt_local.indentexpr = "v:lua.require('nvim-treesitter').indentexpr()"
          end
        end,
      })

      -- auto-install parsers (requires tree-sitter-cli, now installed)
      vim.schedule(function()
        pcall(function()
          require("nvim-treesitter.install").install({
            "lua", "luadoc",
            "python",
            "bash",
            "r",
            "markdown", "markdown_inline",
            "json",
            "yaml", "toml",
            "vim", "vimdoc", "query",
            "dockerfile", "gitcommit", "gitignore",
            "regex",
          })
        end)
      end)
    end,
  },
}
