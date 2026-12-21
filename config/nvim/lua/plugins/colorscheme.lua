vim.pack.add({ "https://github.com/folke/tokyonight.nvim" })

require("tokyonight").setup({
  style = vim.g.tokyonight_style or "moon",
})
vim.cmd([[colorscheme tokyonight]])
