vim.pack.add({ "https://github.com/RRethy/nvim-treesitter-endwise" })

vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
