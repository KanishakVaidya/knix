vim.pack.add({ "https://github.com/folke/snacks.nvim" })

require('snacks').setup({
  bigfile = { enabled = true },
  dashboard = { enabled = false },
  explorer = { enabled = true },
  indent = { enabled = true, animate = {enabled = false} },
  input = { enabled = true },
  -- notifier = { enabled = true, timeout = 3000, },
  picker = { enabled = true, layout = {preset = "ivy"} },
  -- quickfile = { enabled = true },
  scope = { enabled = true },
  scroll = { enabled = false },
  statuscolumn = { enabled = true },
  words = { enabled = true },
  styles = {
    notification = {
      -- wo = { wrap = true } -- Wrap notifications
    }
  }
})

-- Top Pickers & Explorer
vim.keymap.set("n", "<leader><space>", Snacks.picker.smart, { desc = "Smart Find Files" })
vim.keymap.set("n", "<leader>,", Snacks.picker.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<leader>/", Snacks.picker.grep, { desc = "Grep" })
vim.keymap.set("n", "<leader>:", Snacks.picker.command_history, { desc = "Command History" })
-- vim.keymap.set("n", "<leader>n", Snacks.picker.notifications, { desc = "Notification History" })
vim.keymap.set("n", "<leader>e", function() Snacks.explorer() end, { desc = "File Explorer" })
-- find
vim.keymap.set('n', "<leader>bb", Snacks.picker.buffers, { desc = "Buffers" })
vim.keymap.set('n', "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, { desc = "Find Config File" })
vim.keymap.set('n', "<leader>ff", Snacks.picker.files, { desc = "Find Files" })
vim.keymap.set('n', "<leader>fg", Snacks.picker.git_files, { desc = "Find Git Files" })
vim.keymap.set('n', "<leader>fp", Snacks.picker.projects, { desc = "Projects" })
vim.keymap.set('n', "<leader>fr", Snacks.picker.recent, { desc = "Recent" })
-- git
vim.keymap.set('n', "<leader>gb", Snacks.picker.git_branches, { desc = "Git Branches" })
vim.keymap.set('n', "<leader>gl", Snacks.picker.git_log, { desc = "Git Log" })
vim.keymap.set('n', "<leader>gL", Snacks.picker.git_log_line, { desc = "Git Log Line" })
vim.keymap.set('n', "<leader>gs", Snacks.picker.git_status, { desc = "Git Status" })
vim.keymap.set('n', "<leader>gS", Snacks.picker.git_stash, { desc = "Git Stash" })
vim.keymap.set('n', "<leader>gd", Snacks.picker.git_diff, { desc = "Git Diff (Hunks)" })
vim.keymap.set('n', "<leader>gf", Snacks.picker.git_log_file, { desc = "Git Log File" })
-- vim.keymap.set('n', "<leader>gi", function() Snacks.picker.gh_issue() end, { desc = "GitHub Issues (open)" })
-- vim.keymap.set('n', "<leader>gI", function() Snacks.picker.gh_issue({ state = "all" }) end, { desc = "GitHub Issues (all)" })
-- vim.keymap.set('n', "<leader>gp", function() Snacks.picker.gh_pr() end, { desc = "GitHub Pull Requests (open)" })
-- vim.keymap.set('n', "<leader>gP", function() Snacks.picker.gh_pr({ state = "all" }) end, { desc = "GitHub Pull Requests (all)" })
-- grep
vim.keymap.set('n', "<leader>sb", Snacks.picker.lines, { desc = "Buffer Lines" })
vim.keymap.set('n', "<leader>sB", Snacks.picker.grep_buffers, { desc = "Grep Open Buffers" })
vim.keymap.set('n', "<leader>sg", Snacks.picker.grep, { desc = "Grep" })
vim.keymap.set({ "n", "x" }, "<leader>sw", Snacks.picker.grep_word, { desc = "Visual selection or word" })
-- search
vim.keymap.set("n", '<leader>s"', Snacks.picker.registers, { desc = "Registers" })
vim.keymap.set("n", '<leader>s/', Snacks.picker.search_history, { desc = "Search History" })
vim.keymap.set("n", "<leader>sa", Snacks.picker.autocmds, { desc = "Autocmds" })
vim.keymap.set("n", "<leader>sc", Snacks.picker.command_history, { desc = "Command History" })
vim.keymap.set("n", "<leader>sC", Snacks.picker.commands, { desc = "Commands" })
vim.keymap.set("n", "<leader>sd", Snacks.picker.diagnostics, { desc = "Diagnostics" })
vim.keymap.set("n", "<leader>sD", Snacks.picker.diagnostics_buffer, { desc = "Buffer Diagnostics" })
vim.keymap.set("n", "<leader>sh", Snacks.picker.help, { desc = "Help Pages" })
vim.keymap.set("n", "<leader>sH", Snacks.picker.highlights, { desc = "Highlights" })
vim.keymap.set("n", "<leader>si", Snacks.picker.icons, { desc = "Icons" })
vim.keymap.set("n", "<leader>sj", Snacks.picker.jumps, { desc = "Jumps" })
vim.keymap.set("n", "<leader>sk", Snacks.picker.keymaps, { desc = "Keymaps" })
vim.keymap.set("n", "<leader>sl", Snacks.picker.loclist, { desc = "Location List" })
vim.keymap.set("n", "<leader>sm", Snacks.picker.marks, { desc = "Marks" })
vim.keymap.set("n", "<leader>sM", Snacks.picker.man, { desc = "Man Pages" })
vim.keymap.set("n", "<leader>sp", Snacks.picker.lazy, { desc = "Search for Plugin Spec" })
vim.keymap.set("n", "<leader>sq", Snacks.picker.qflist, { desc = "Quickfix List" })
vim.keymap.set("n", "<leader>sR", Snacks.picker.resume, { desc = "Resume" })
vim.keymap.set("n", "<leader>su", Snacks.picker.undo, { desc = "Undo History" })
vim.keymap.set("n", "<leader>uC", Snacks.picker.colorschemes, { desc = "Colorschemes" })
-- LSP
vim.keymap.set("n", "<leader>cd", Snacks.picker.lsp_definitions, { desc = "Goto Definition" })
vim.keymap.set("n", "<leader>cD", Snacks.picker.lsp_declarations, { desc = "Goto Declaration" })
vim.keymap.set("n", "<leader>cr", Snacks.picker.lsp_references, { desc = "References", nowait = true })
vim.keymap.set("n", "<leader>cI", Snacks.picker.lsp_implementations, { desc = "Goto Implementation" })
vim.keymap.set("n", "<leader>cy", Snacks.picker.lsp_type_definitions, { desc = "Goto T[y]pe Definition" })
vim.keymap.set("n", "<leader>cai",Snacks.picker.lsp_incoming_calls, { desc = "C[a]lls Incoming" })
vim.keymap.set("n", "<leader>cao",Snacks.picker.lsp_outgoing_calls, { desc = "C[a]lls Outgoing" })
vim.keymap.set("n", "<leader>cs", Snacks.picker.lsp_symbols, { desc = "LSP Symbols" })
vim.keymap.set("n", "<leader>cS", Snacks.picker.lsp_workspace_symbols, { desc = "LSP Workspace Symbols" })
-- Other
vim.keymap.set("n",           "<leader>z",  function() Snacks.zen() end, { desc = "Toggle Zen Mode" })
vim.keymap.set("n",           "<leader>Z",  Snacks.zen.zoom, { desc = "Toggle Zoom" })
vim.keymap.set("n",           "<leader>.",  function() Snacks.scratch() end, { desc = "Toggle Scratch Buffer" })
vim.keymap.set("n",           "<leader>S",  Snacks.scratch.select, { desc = "Select Scratch Buffer" })
vim.keymap.set("n",           "<leader>n",  Snacks.notifier.show_history, { desc = "Notification History" })
vim.keymap.set("n",           "<leader>bd", function() Snacks.bufdelete() end, { desc = "Delete Buffer" })
vim.keymap.set("n",           "<leader>cR", Snacks.rename.rename_file, { desc = "Rename File" })
vim.keymap.set({ "n", "v" },  "<leader>gB", function() Snacks.gitbrowse() end, { desc = "Git Browse" })
vim.keymap.set("n",           "<leader>gg", function() Snacks.lazygit() end, { desc = "Lazygit" })
vim.keymap.set("n",           "<leader>un", Snacks.notifier.hide, { desc = "Dismiss All Notifications" })
vim.keymap.set({"n", "t"},    "<c-/>",      function() Snacks.terminal() end, { desc = "Toggle Terminal" })
vim.keymap.set("n",           "<c-_>",      function() Snacks.terminal() end, { desc = "which_key_ignore" })
vim.keymap.set({ "n", "t" },  "]]",         function() Snacks.words.jump(vim.v.count1) end, { desc = "Next Reference" })
vim.keymap.set({ "n", "t" },  "[[",         function() Snacks.words.jump(-vim.v.count1) end, { desc = "Prev Reference" })
