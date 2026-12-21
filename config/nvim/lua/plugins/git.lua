vim.pack.add({
  { src = "https://github.com/lewis6991/gitsigns.nvim", version = vim.version.range("2.*") },
  "https://github.com/candy12t/github-link.nvim",
})

require("gitsigns").setup({
  numhl = true,
  current_line_blame = true,
})

require("github-link").setup({})
