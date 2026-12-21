require("lspsaga").setup({
  symbol_in_winbar = {
    enable = false,
    show_file = false,
  },
})

local keymap_opts = { noremap = true, silent = true }
vim.keymap.set("n", "gd", ":Lspsaga goto_definition<CR>", keymap_opts)
vim.keymap.set("n", "grn", ":Lspsaga rename<CR>", keymap_opts)
vim.keymap.set("n", "gra", ":Lspsaga code_action<CR>", keymap_opts)
vim.keymap.set("n", "grr", ":Lspsaga finder<CR>", keymap_opts)
vim.keymap.set("n", "grt", ":Lspsaga goto_type_definition<CR>", keymap_opts)
vim.keymap.set("n", "gO", ":Lspsaga outline<CR>", keymap_opts)
vim.keymap.set("n", "K", ":Lspsaga hover_doc<CR>", keymap_opts)
