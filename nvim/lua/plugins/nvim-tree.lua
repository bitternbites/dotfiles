vim.pack.add({ "https://github.com/kyazdani42/nvim-tree.lua" })

vim.keymap.set("n", "<leader>yh", function()
  local api = require('nvim-tree.api')
  api.tree.toggle()
end, { desc = "NvimTree" })

require("nvim-tree").setup({
  update_cwd = true,
  renderer = {
    icons = {
      show = {
        file = false,
        folder = false,
        folder_arrow = true,
        git = true,
      },
      glyphs = {
        default = '',
        symlink = '',
        git = {
          unstaged  = '△',
          staged    = '✓',
          unmerged  = '!',
          renamed   = '-',
          untracked = '+',
          deleted   = '×',
          ignored   = '~',
        },
        folder = {
          arrow_closed = '▶',
          arrow_open   = '▼',
          default      = '▶',
          open         = '▼',
          empty        = '▷',
          empty_open   = '▽',
        }
      }
    }
  },
})
