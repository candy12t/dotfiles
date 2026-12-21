return {
  {
    "ibhagwan/fzf-lua",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    keys = {
      { "<leader>ff", ":FzfLua files<CR>", mode = "n", noremap = true, silent = true },
      { "<leader>fr", ":FzfLua grep_project<CR>", mode = "n", noremap = true, silent = true },
    },
    opts = {
      { "telescope", "fzf-native" },
      ui_select = {},
      grep = {
        rg_opts = [[--sort-files --hidden --column --line-number --no-heading --color=always --smart-case -g "!.git"]],
      },
    },
  },
}
