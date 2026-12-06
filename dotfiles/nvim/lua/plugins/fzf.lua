vim.pack.add({
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/otavioschwanck/fzf-lua-explorer.nvim"
})


require('fzf-lua').setup({
  keymap = {
    builtin = {
      ['<C-h>'] = "toggle-help",
      ['<M-j>'] = "preview-page-down",
      ['<M-k>'] = "preview-page-up",
    }
  }
})

require('fzf-lua-explorer').setup({
  show_icons = true,
  create_file_from_input = true,
})

-- Top-level Doom shortcuts
vim.keymap.set('n', '<leader><leader>', FzfLua.commands, { desc = '[S]earch [C]ommands' })
vim.keymap.set("n", "<leader>.", function() require('fzf-lua-explorer').explorer({ cwd = vim.fn.expand("%:p:h") }) end, { desc = "Browse files from here" })
vim.keymap.set("n", "<leader>,", FzfLua.buffers, { desc = "Switch buffer" })
vim.keymap.set("n", "<leader>/", FzfLua.live_grep, { desc = "Search project (ripgrep)" })
-- vim.keymap.add("n", "<leader>u", "<cmd>UndotreeToggle<cr>", desc = "Undo tree")

-- [f] File
vim.keymap.set('n', '<leader>ff', function() require('fzf-lua-explorer').explorer({ cwd = vim.fn.expand("%:p:h") }) end, { desc = 'find files' })
vim.keymap.set('n', '<leader>fF', FzfLua.files, { desc = 'Search all files from root' })
vim.keymap.set('n', '<leader>fr', FzfLua.oldfiles, { desc = 'recent files' })
vim.keymap.set( 'n', '<leader>fp', function() FzfLua.files({ cwd = vim.fn.expand("~/.config/nvim")}) end, { desc = "Open private config" })
vim.keymap.set('n', '<leader>fR', ":saveas ", { desc = "Rename/copy file" })
vim.keymap.set('n', '<leader>fD', function() 
  os.remove(vim.fn.expand("%")); vim.cmd("bdelete!") 
end, { desc = "Delete this file" })

-- [b] Buffer
vim.keymap.set('n', '<leader>bb', FzfLua.buffers, { desc = "Switch buffer" })

-- [t] Tabs
vim.keymap.set('n', '<leader>tt', FzfLua.tabs, { desc = "Switch tabs" })

-- [g] Git (Magit style)
-- vim.keymap.set('n', "<leader>gg", ":Neogit<cr>", desc = "Neogit status (Magit)" },
vim.keymap.set('n', "<leader>gb", FzfLua.git_branches, { desc = "Switch branch" })
vim.keymap.set('n', "<leader>gc", FzfLua.git_commits, { desc = "Git log/commits" })
vim.keymap.set('n', "<leader>gs", FzfLua.git_status, { desc = "Git status files" })
-- vim.keymap.set('n', "<leader>gB", "<cmd>Gitsigns blame_line<cr>", { desc = "Blame line" })
-- vim.keymap.set('n', "<leader>gd", "<cmd>Gitsigns diffthis<cr>", { desc = "Diff buffer" })
-- vim.keymap.set('n', "<leader>gr", "<cmd>Gitsigns reset_hunk<cr>", { desc = "Revert hunk" })


-- [s] Search
vim.keymap.set("n", "<leader>ss", FzfLua.grep, { desc = "Search buffer (Swiper)" })
vim.keymap.set("n", "<leader>sp", FzfLua.live_grep, { desc = "Search project" })
vim.keymap.set("n", "<leader>si", FzfLua.lsp_document_symbols, { desc = "Jump to symbol" })
vim.keymap.set("n", "<leader>sm", FzfLua.marks, { desc = "Jump to mark" })
vim.keymap.set("n", "<leader>sr", FzfLua.resume, { desc = "Resume last search" })


-- [h] Help
vim.keymap.set("n", "<leader>hf", FzfLua.helptags, { desc = "Describe function/help" })
vim.keymap.set("n", "<leader>hk", FzfLua.keymaps, { desc = "Describe keybindings" })
vim.keymap.set("n", "<leader>hm", FzfLua.manpages, { desc = "Man pages" })
vim.keymap.set("n", "<leader>ht", FzfLua.colorschemes, { desc = "Load theme" })


-- [p] Project
vim.keymap.set("n", "<leader>pf", FzfLua.git_files, { desc = "Find file in project" })
-- vim.keymap.set("n", "<leader>pp", builtin.projects, { desc = "Switch project" })
vim.keymap.set("n", "<leader>ps", FzfLua.live_grep, { desc = "Search in project" })
vim.keymap.set("n", "<leader>pb", FzfLua.buffers, { desc = "Switch project buffer" })


-- [c] Code / LSP
-- Add LSP pickers when an LSP attaches to a buffer.
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('fzf-lsp-attach', { clear = true }),
  callback = function(event)
    local buf = event.buf

    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = buf, desc = "Code action" })
    vim.keymap.set("n", "<leader>cd", FzfLua.lsp_definitions, { buffer = buf, desc = "Jump to definition" })
    vim.keymap.set("n", "<leader>cD", FzfLua.lsp_references, { buffer = buf, desc = "Jump to references" })
    vim.keymap.set("n", "<leader>cf", function() vim.lsp.buf.format({ async = true }) end, { buffer = buf, desc = "Format buffer/region" })
    vim.keymap.set("n", "<leader>ci", FzfLua.lsp_implementations, { buffer = buf, desc = "Find implementations" })
    -- Fuzzy find all the symbols (variables, functions, types) in your current document.
    vim.keymap.set("n", "<leader>cj", FzfLua.lsp_document_symbols, { buffer = buf, desc = "Jump to symbol (imenu)" })
    -- Same but for entire project.
    vim.keymap.set("n", "<leader>cJ", FzfLua.lsp_workspace_symbols, { buffer = buf, desc = "Jump to workspace symbol" })
    vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { buffer = buf, desc = "Rename symbol" })
    vim.keymap.set("n", "<leader>cx", FzfLua.diagnostics_document, { buffer = buf, desc = "List errors/diagnostics" })
    -- Jump to the type of the word under your cursor.
    -- Useful when you're not sure what type a variable is and you want to see
    -- the definition of its *type*, not where it was *defined*.
    vim.keymap.set("n", "<leader>ct", FzfLua.lsp_typedefs, { buffer = buf, desc = '[G]oto [T]ype Definition' })
  end,
})

