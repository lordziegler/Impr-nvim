-- # ---------------------------------------
-- # imperator    core keymaps (non-plugin)
-- # Source:     ~/.config/nvim/lua/config/keymaps.lua
-- # ---------------------------------------

local map = vim.keymap.set

-- ── window navigation ─────────────────────────────────────────────
map("n", "<C-h>", "<C-w>h", { desc = "Window Left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window Down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window Up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window Right" })

-- window resize
map("n", "<C-Up>",    "<cmd>resize +2<cr>",          { desc = "Increase Height" })
map("n", "<C-Down>",  "<cmd>resize -2<cr>",          { desc = "Decrease Height" })
map("n", "<C-Left>",  "<cmd>vertical resize -2<cr>", { desc = "Decrease Width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Width" })

-- ── buffer navigation ─────────────────────────────────────────────
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>",     { desc = "Next Buffer" })
map("n", "<leader>bd", function() Snacks.bufdelete.delete() end,  { desc = "Delete Buffer" })
map("n", "<leader>bD", "<cmd>%bdelete<cr>",                       { desc = "Delete All Buffers" })
map("n", "<leader>bo", function() Snacks.bufdelete.other() end,   { desc = "Delete Other Buffers" })

-- ── editing quality-of-life ───────────────────────────────────────
map("n", "<Esc>",  "<cmd>nohlsearch<cr>",  { desc = "Clear Search" })
map("v", "<",      "<gv",                  { desc = "Indent Left" })
map("v", ">",      ">gv",                  { desc = "Indent Right" })

-- move lines (Alt+j/k)
map("n", "<A-j>", "<cmd>m .+1<cr>==",          { desc = "Move Line Down" })
map("n", "<A-k>", "<cmd>m .-2<cr>==",          { desc = "Move Line Up" })
map("v", "<A-j>", ":m '>+1<cr>gv=gv",          { desc = "Move Selection Down" })
map("v", "<A-k>", ":m '<-2<cr>gv=gv",          { desc = "Move Selection Up" })

-- better yank: Y yanks to end of line (consistent with D, C)
map("n", "Y", "y$", { desc = "Yank to EOL" })

-- ── snacks picker (<leader>f*) ────────────────────────────────────
map("n", "<leader>ff", function() Snacks.picker.files() end,           { desc = "Find Files" })
map("n", "<leader>fg", function() Snacks.picker.grep() end,            { desc = "Live Grep" })
map("n", "<leader>fr", function() Snacks.picker.recent() end,          { desc = "Recent Files" })
map("n", "<leader>fb", function() Snacks.picker.buffers() end,         { desc = "Buffers" })
map("n", "<leader>fh", function() Snacks.picker.help() end,            { desc = "Help Pages" })
map("n", "<leader>fc", function() Snacks.picker.command_history() end, { desc = "Command History" })
map("n", "<leader>fs", function() Snacks.picker.lsp_symbols() end,     { desc = "LSP Symbols" })
map("n", "<leader>fd", function() Snacks.picker.diagnostics() end,     { desc = "Diagnostics" })
map("n", "<leader>fw", function() Snacks.picker.grep_word() end,       { desc = "Grep Word" })
map("n", "<leader>ft", function() Snacks.picker.todo_comments() end,   { desc = "TODOs" })
map("n", "<leader>f.", function()
  Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Config Files" })

-- ── git (<leader>g*) ─────────────────────────────────────────────
map("n", "<leader>gg", function() Snacks.lazygit.open() end,         { desc = "LazyGit" })
map("n", "<leader>gb", function() Snacks.git.blame_line() end,        { desc = "Git Blame Line" })
map("n", "<leader>gL", function() Snacks.picker.git_log() end,        { desc = "Git Log" })
map("n", "<leader>gs", function() Snacks.picker.git_status() end,     { desc = "Git Status" })
map("n", "<leader>gB", function() Snacks.gitbrowse.open() end,        { desc = "Git Browse" })

-- ── diagnostics ───────────────────────────────────────────────────
map("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end,  { desc = "Next Diagnostic" })
map("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, { desc = "Prev Diagnostic" })
map("n", "<leader>cd", vim.diagnostic.open_float,                   { desc = "Line Diagnostics" })

-- ── misc ─────────────────────────────────────────────────────────
map("n", "<leader>L",  "<cmd>Lazy<cr>",  { desc = "Lazy" })
map("n", "<leader>M",  "<cmd>Mason<cr>", { desc = "Mason" })
map("n", "<leader>un", function() Snacks.notifier.hide() end, { desc = "Dismiss Notifications" })
