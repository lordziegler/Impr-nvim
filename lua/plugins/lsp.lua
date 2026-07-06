-- # ---------------------------------------
-- # imperator    LSP: native Neovim 0.11+ API + Mason
-- # Source:     ~/.config/nvim/lua/plugins/lsp.lua
-- # ---------------------------------------
-- Neovim 0.11+ has vim.lsp.config() / vim.lsp.enable() built-in.
-- nvim-lspconfig v3 provides server default configs in its lsp/ dir,
-- auto-loaded by Neovim. The old require("lspconfig").server.setup()
-- pattern is deprecated and removed here entirely.

return {
  -- installer UI for LSP servers, linters, formatters
  {
    "williamboman/mason.nvim",
    cmd   = "Mason",
    build = ":MasonUpdate",
    opts  = { ui = { border = "single" } },
  },

  -- mason-lspconfig: bridges mason package names to lspconfig server names
  -- No ensure_installed: install manually via :Mason to avoid startup failures
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = { ensure_installed = {} },
  },

  -- nvim-lspconfig v3: provides default server configs in lsp/ directory
  -- We use it only for the server definitions; setup is done via vim.lsp.*
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    event  = { "BufReadPost", "BufNewFile" },
    config = function()
      -- ── diagnostics appearance ────────────────────────────────
      vim.diagnostic.config({
        virtual_text     = { prefix = "●", spacing = 4 },
        signs            = true,
        underline        = true,
        update_in_insert = false,
        severity_sort    = true,
        float = {
          border    = "single",
          source    = true,
          max_width = 80,
        },
      })

      -- ── keymaps on attach ─────────────────────────────────────
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("imperator_lsp_attach", { clear = true }),
        callback = function(args)
          local buf = args.buf
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
          end
          map("n", "gd",  vim.lsp.buf.definition,      "Go to Definition")
          map("n", "gD",  vim.lsp.buf.declaration,     "Go to Declaration")
          map("n", "gr",  vim.lsp.buf.references,      "References")
          map("n", "gI",  vim.lsp.buf.implementation,  "Go to Implementation")
          map("n", "gy",  vim.lsp.buf.type_definition, "Type Definition")
          map("n", "K",   vim.lsp.buf.hover,           "Hover Docs")
          map("n", "gK",  vim.lsp.buf.signature_help,  "Signature Help")
          map("n", "<leader>cr", vim.lsp.buf.rename,       "Rename Symbol")
          map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
        end,
      })

      -- ── global capabilities (merged into every server) ────────
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      -- ── per-server overrides ──────────────────────────────────
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim", "Snacks" } },
            workspace   = { checkThirdParty = false },
            telemetry   = { enable = false },
          },
        },
      })

      vim.lsp.config("pyright", {
        settings = {
          python = {
            analysis = { typeCheckingMode = "basic" },
          },
        },
      })

      -- ── enable servers (nvim-lspconfig lsp/ provides the defaults) ──
      -- Install these via :Mason first if not already installed
      vim.lsp.enable({ "lua_ls", "pyright", "bashls", "jsonls", "yamlls" })
    end,
  },
}
