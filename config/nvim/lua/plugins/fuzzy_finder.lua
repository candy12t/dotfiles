vim.pack.add({
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/nvim-tree/nvim-web-devicons",
})

vim.keymap.set("n", "<leader>ff", "<Cmd>FzfLua files<CR>", { desc = "FzfLua files" })
vim.keymap.set("n", "<leader>fr", "<Cmd>FzfLua grep_project<CR>", { desc = "FzfLua grep project" })

require("fzf-lua").setup({
  { "telescope", "fzf-native" },
  ui_select = {},
  grep = {
    rg_opts = [[--sort-files --hidden --column --line-number --no-heading --color=always --smart-case -g "!.git"]],
  },
})
