vim.pack.add({
  { src = "https://github.com/smoka7/hop.nvim", version = vim.version.range("2.*") },
  "https://github.com/windwp/nvim-autopairs",
})

require("hop").setup({})

local hint_char1 = function(direction, current_line_only, hint_offset)
  local hop = require("hop")
  local directions = require("hop.hint").HintDirection

  return function()
    hop.hint_char1({
      direction = directions[direction],
      current_line_only = current_line_only,
      hint_offset = hint_offset,
    })
  end
end

vim.keymap.set("n", "f", hint_char1("AFTER_CURSOR", true, 0), { desc = "Hop to char forward" })
vim.keymap.set("n", "F", hint_char1("BEFORE_CURSOR", true, 0), { desc = "Hop to char backward" })
vim.keymap.set("n", "t", hint_char1("AFTER_CURSOR", true, -1), { desc = "Hop till char forward" })
vim.keymap.set("n", "T", hint_char1("BEFORE_CURSOR", true, -1), { desc = "Hop till char backward" })

require("nvim-autopairs").setup({})
