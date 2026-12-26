vim.pack.add({
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
  { src = "https://github.com/lukas-reineke/indent-blankline.nvim", version = vim.version.range("3.*") },
  "https://github.com/kevinhwang91/nvim-ufo",
  "https://github.com/kevinhwang91/promise-async",
})

require("lualine").setup({
  options = {
    theme = "tokyonight",
    disabled_filetypes = {
      winbar = { "neo-tree" },
    },
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff", "diagnostics" },
    lualine_c = { "filename" },
    lualine_x = {
      "lsp_status",
      "encoding",
      { "fileformat", symbols = { unix = "LF", dos = "CRLF", mac = "CR" } },
      "filetype",
    },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
  tabline = {
    lualine_a = {
      { "buffers", section_separators = { left = "", right = "" }, component_separators = { left = "", right = "" } },
    },
    lualine_z = {
      { "tabs", section_separators = { left = "", right = "" }, component_separators = { left = "", right = "" } },
    },
  },
  winbar = {
    lualine_c = {
      { "filename", path = 3, shorting_target = 0, separator = "›" },
      function()
        return require("lspsaga.symbol.winbar").get_bar() or ""
      end,
    },
  },
  inactive_winbar = {
    lualine_c = {
      { "filename", path = 3, shorting_target = 0 },
    },
  },
  extensions = { "fzf", "neo-tree" },
})

require("ibl").setup({
  scope = {
    enabled = false,
  },
})

require("ufo").setup({
  provider_selector = function(_, ft, _)
    local ftMap = {
      go = { "treesitter" },
    }
    return ftMap[ft] or ""
  end,
})
