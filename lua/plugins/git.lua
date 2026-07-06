-- # ---------------------------------------
-- # imperator    git: gitsigns (hunks, blame, signs)
-- # Source:     ~/.config/nvim/lua/plugins/git.lua
-- # ---------------------------------------
-- Note: GitSigns* highlight groups are defined in imperator/groups.lua

return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts  = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
        untracked    = { text = "▎" },
      },
      current_line_blame_opts = {
        delay = 400,
      },
      on_attach = function(buf)
        local gs  = package.loaded.gitsigns
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
        end

        -- hunk navigation
        map("n", "]h", function()
          if vim.wo.diff then return "]c" end
          gs.next_hunk()
        end, "Next Hunk")
        map("n", "[h", function()
          if vim.wo.diff then return "[c" end
          gs.prev_hunk()
        end, "Prev Hunk")

        -- hunk actions
        map("n", "<leader>hs", gs.stage_hunk,   "Stage Hunk")
        map("n", "<leader>hr", gs.reset_hunk,   "Reset Hunk")
        map("v", "<leader>hs", function()
          gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Stage Hunk (range)")
        map("v", "<leader>hr", function()
          gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Reset Hunk (range)")
        map("n", "<leader>hS", gs.stage_buffer,    "Stage Buffer")
        map("n", "<leader>hR", gs.reset_buffer,    "Reset Buffer")
        map("n", "<leader>hu", gs.undo_stage_hunk, "Undo Stage Hunk")
        map("n", "<leader>hp", gs.preview_hunk,    "Preview Hunk")
        map("n", "<leader>hb", function()
          gs.blame_line({ full = true })
        end, "Blame Line")
        map("n", "<leader>hB", gs.toggle_current_line_blame, "Toggle Blame")
        map("n", "<leader>hd", gs.diffthis,                  "Diff This")
        map("n", "<leader>hD", function() gs.diffthis("~") end, "Diff This ~")

        -- text object: ih = inner hunk
        map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Select Hunk")
      end,
    },
  },
}
