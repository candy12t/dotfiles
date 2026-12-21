vim.pack.add({
  "https://github.com/candy12t/nb.nvim",
  "https://github.com/ibhagwan/fzf-lua",
})

require("nb").setup({
  picker = "fzf-lua",
})

-- stylua: ignore start
vim.keymap.set("n", "<leader>na", function() require("nb").add() end, { desc = "nb add" })
vim.keymap.set("n", "<leader>nA", function() require("nb").add_select() end, { desc = "nb add (select notebook)" })
vim.keymap.set("n", "<leader>ni", function() require("nb").import_image() end, { desc = "nb import image" })
vim.keymap.set("n", "<leader>nl", function() require("nb").link() end, { desc = "nb link" })
vim.keymap.set("n", "<leader>nm", function() require("nb").move() end, { desc = "nb move to notebook" })
vim.keymap.set("n", "<leader>nM", function() require("nb").adopt_buffer() end, { desc = "nb adopt current buffer" })
vim.keymap.set("n", "<leader>np", function() require("nb").pick() end, { desc = "nb picker" })
vim.keymap.set("n", "<leader>ng", function() require("nb").grep() end, { desc = "nb grep" })
-- stylua: ignore end
