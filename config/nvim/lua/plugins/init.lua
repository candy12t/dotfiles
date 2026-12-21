vim.pack.add({
  "https://github.com/folke/tokyonight.nvim",

  "https://github.com/hrsh7th/nvim-cmp",
  "https://github.com/hrsh7th/cmp-buffer",
  "https://github.com/hrsh7th/cmp-cmdline",
  "https://github.com/hrsh7th/cmp-nvim-lsp",
  "https://github.com/hrsh7th/cmp-nvim-lsp-signature-help",
  "https://github.com/hrsh7th/cmp-path",
  "https://github.com/onsails/lspkind.nvim",
  "https://github.com/windwp/nvim-autopairs",

  { src = "https://github.com/nvim-neo-tree/neo-tree.nvim", version = vim.version.range("3.*") },
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/MunifTanjim/nui.nvim",

  "https://github.com/ibhagwan/fzf-lua",

  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/glepnir/lspsaga.nvim",

  "https://github.com/candy12t/github-link.nvim",
  { src = "https://github.com/smoka7/hop.nvim", version = vim.version.range("2.*") },

  "https://github.com/candy12t/nb.nvim",

  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  "https://github.com/RRethy/nvim-treesitter-endwise",

  "https://github.com/nvim-lualine/lualine.nvim",
  { src = "https://github.com/lukas-reineke/indent-blankline.nvim", version = vim.version.range("3.*") },
  { src = "https://github.com/lewis6991/gitsigns.nvim", version = vim.version.range("2.*") },
  -- { src = "https://github.com/kevinhwang91/nvim-ufo", version = vim.version.range("1.*") },
  "https://github.com/kevinhwang91/nvim-ufo",
  "https://github.com/kevinhwang91/promise-async",
  -- "https://github.com/sindrets/diffview.nvim",
})

require("plugins.colorscheme")
require("plugins.cmp")
require("plugins.filer")
require("plugins.fuzzy_finder")
require("plugins.lsp")
require("plugins.misc")
require("plugins.nb")
require("plugins.treesitter")
require("plugins.ui")
