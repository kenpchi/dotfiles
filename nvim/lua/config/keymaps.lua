vim.keymap.set("i", "<M-BS>", "<C-w>", { desc = "Delete word backward" })

vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

vim.keymap.set("x", "<", "<gv", { desc = "Indent left" })
vim.keymap.set("x", ">", ">gv", { desc = "Indent right" })

vim.keymap.set("n", "<leader>dj", "<cmd>t .<cr>==", { desc = "Duplicate line down" })
vim.keymap.set("n", "<leader>dk", "<cmd>t .-1<cr>==", { desc = "Duplicate line up" })
vim.keymap.set("x", "<leader>dj", ":t '><cr>gv=gv", { desc = "Duplicate selection down" })
vim.keymap.set("x", "<leader>dk", ":t '<-1<cr>gv=gv", { desc = "Duplicate selection up" })

vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code actions" })
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })

vim.keymap.set("n", "[d", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Previous diagnostic" })

vim.keymap.set("n", "]d", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Next diagnostic" })

vim.keymap.set("n", "<leader>dl", function()
  vim.diagnostic.open_float(nil, {
    focusable = true,
    border = "rounded",
    source = true,
  })
end, { desc = "Line diagnostics" })
