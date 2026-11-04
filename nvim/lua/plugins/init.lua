vim.pack.add({
  { src = "https://github.com/redbug312/cactusbuddy", version = "wip-reg-update" },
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
require("mini.operators").setup()
require("mini.pairs").setup()

require("plugins.aerial")
require("plugins.blink")
require("plugins.diff")
require("plugins.lsp")
require("plugins.mason")
require("plugins.nvim-tree")
require("plugins.sidekick")
require("plugins.telescope")
require("plugins.treesitter")
