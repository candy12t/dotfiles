vim.pack.add({
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/nvim-tree/nvim-web-devicons",
})

vim.keymap.set("n", "<leader>ff", ":FzfLua files<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fr", ":FzfLua grep_project<CR>", { noremap = true, silent = true })

require("fzf-lua").setup({
  { "telescope", "fzf-native" },
  ui_select = {},
  grep = {
    rg_opts = [[--sort-files --hidden --column --line-number --no-heading --color=always --smart-case -g "!.git"]],
  },
})
