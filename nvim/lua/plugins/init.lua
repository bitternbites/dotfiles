vim.pack.add({
  "https://github.com/ardeagulps/base16-cactus",
  "https://github.com/echasnovski/mini.base16",
  "https://github.com/echasnovski/mini.statusline",
  "https://github.com/dstein64/vim-startuptime",
  "https://github.com/tpope/vim-fugitive",
  "https://github.com/chrisgrieser/nvim-early-retirement",
  "https://github.com/echasnovski/mini.align",
  "https://github.com/echasnovski/mini.operators",
  "https://github.com/echasnovski/mini.pairs",
  "https://github.com/kylechui/nvim-surround",
  "https://github.com/tpope/vim-repeat",
})

require("mini.align").setup()
require("mini.operators").setup({ replace = { prefix = "gR" }, exchange = { prefix = "cx" } })  -- keep gr* (LSP) and gx built-ins
require("mini.pairs").setup()

require("plugins.blink")
require("plugins.diff")
require("plugins.lsp")
require("plugins.mini")
require("plugins.mason")
require("plugins.sidekick")
require("plugins.telescope")
require("plugins.treesitter")
