vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/glepnir/lspsaga.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
})

require("lspsaga").setup({
  symbol_in_winbar = {
    enable = false,
    show_file = false,
  },
})

vim.keymap.set("n", "gd", "<Cmd>Lspsaga goto_definition<CR>", { desc = "Lspsaga goto definition" })
vim.keymap.set("n", "grn", "<Cmd>Lspsaga rename<CR>", { desc = "Lspsaga rename" })
vim.keymap.set("n", "gra", "<Cmd>Lspsaga code_action<CR>", { desc = "Lspsaga code action" })
vim.keymap.set("n", "grr", "<Cmd>Lspsaga finder<CR>", { desc = "Lspsaga finder" })
vim.keymap.set("n", "grt", "<Cmd>Lspsaga goto_type_definition<CR>", { desc = "Lspsaga goto type definition" })
vim.keymap.set("n", "gO", "<Cmd>Lspsaga outline<CR>", { desc = "Lspsaga outline" })
vim.keymap.set("n", "K", "<Cmd>Lspsaga hover_doc<CR>", { desc = "Lspsaga hover doc" })
