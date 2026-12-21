vim.diagnostic.config({
  virtual_text = true,
})

local format_group = vim.api.nvim_create_augroup("LspFormat", {})

vim.api.nvim_create_autocmd("LspAttach", {
  group = format_group,
  callback = function(args)
    vim.api.nvim_clear_autocmds({
      buffer = args.buf,
      group = format_group,
    })
    vim.api.nvim_create_autocmd("BufWritePre", {
      buffer = args.buf,
      group = format_group,
      callback = function()
        vim.lsp.buf.format({ async = false, timeout_ms = 1000 })
      end,
    })
  end,
})

vim.lsp.enable({ "efm", "gopls", "lua_ls", "nil_ls", "rust_analyzer" })
