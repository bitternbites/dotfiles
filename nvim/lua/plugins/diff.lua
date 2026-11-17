vim.pack.add({ { src = "https://github.com/echasnovski/mini.diff", version = vim.version.range("*") } })

vim.keymap.set("n", "<f4>", function()
  require("mini.diff").toggle_overlay()
end, { desc = "Toggle diff overlay" })

vim.keymap.set("n", "[h", function()
  require("mini.diff").goto_hunk("prev")
end, { desc = "Previous hunk" })

vim.keymap.set("n", "]h", function()
  require("mini.diff").goto_hunk("next")
end, { desc = "Next hunk" })

require("mini.diff").setup({
  view = {
    style = "sign",
    signs = {
      add = "│",
      change = "│",
      delete = "═",
    },
  },
})
