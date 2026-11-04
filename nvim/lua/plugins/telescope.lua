vim.pack.add({
  "https://github.com/nvim-lua/popup.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-telescope/telescope-project.nvim",
  "https://github.com/nvim-telescope/telescope-bibtex.nvim",
  "https://github.com/nvim-telescope/telescope-ui-select.nvim",
  "https://github.com/nvim-telescope/telescope.nvim",
})

vim.keymap.set("n", "<leader>fa", function()
  require('telescope.builtin').builtin()
end)
vim.keymap.set("n", "<leader>fb", function()
  require('telescope.builtin').buffers()
end)
vim.keymap.set("n", "<leader>ff", function()
  require('telescope.builtin').find_files()
end)
vim.keymap.set("n", "<leader>fg", function()
  require('telescope.builtin').live_grep()
end)
vim.keymap.set("n", "<leader>fh", function()
  require('telescope.builtin').highlights()
end)
vim.keymap.set("n", "<leader>fl", function()
  require('telescope.builtin').diagnostics()
end)
vim.keymap.set("n", "<leader>fm", function()
  require('telescope.builtin').marks()
end)
vim.keymap.set("n", "<leader>fo", function()
  require('telescope.builtin').oldfiles()
end)
vim.keymap.set("n", "<leader>fp", function()
  require('telescope').extensions.project.project()
end)
vim.keymap.set("n", "<leader>fr", function()
  require('telescope.builtin').lsp_references()
end)
vim.keymap.set("n", "<leader>fs", function()
  require('telescope').extensions.aerial.aerial()
end)

local telescope = require('telescope')

telescope.setup {
  defaults = {
    mappings = {
      i = {
        ["<c-down>"] = function(...)
          return require("telescope.actions").cycle_history_next(...)
        end,
        ["<c-up>"] = function(...)
          return require("telescope.actions").cycle_history_prev(...)
        end,
      }
    }
  },
  extensions = {
    ['ui-select'] = {
      require('telescope.themes').get_dropdown()
    },
    project = {
      theme = "dropdown",
      sync_with_nvim_tree = true,
    }
  }
}

telescope.load_extension('project')
telescope.load_extension('aerial')
telescope.load_extension('bibtex')
telescope.load_extension('ui-select')
