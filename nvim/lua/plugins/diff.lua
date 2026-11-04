vim.pack.add({ { src = "https://github.com/echasnovski/mini.diff", version = vim.version.range("*") } })

vim.keymap.set("n", "<f4>", function()
  require("mini.diff").toggle_overlay()
end, { desc = "Toggle diff overlay" })

vim.keymap.set({ "n", "v" }, "<leader>hs", function()
  local mode = vim.api.nvim_get_mode().mode
  if mode:find("[vV\22]") then
    vim.cmd("normal! \27")
    require("mini.diff").do_hunks(0, "apply", { line_start = vim.fn.line("'<"), line_end = vim.fn.line("'>") })
  else
    require("mini.diff").do_hunks(0, "apply", { line_start = vim.fn.line("."), line_end = vim.fn.line(".") })
  end
end, { desc = "Stage hunk" })

vim.keymap.set({ "n", "v" }, "<leader>hr", function()
  local mode = vim.api.nvim_get_mode().mode
  if mode:find("[vV\22]") then
    vim.cmd("normal! \27")
    require("mini.diff").do_hunks(0, "reset", { line_start = vim.fn.line("'<"), line_end = vim.fn.line("'>") })
  else
    require("mini.diff").do_hunks(0, "reset", { line_start = vim.fn.line("."), line_end = vim.fn.line(".") })
  end
end, { desc = "Reset hunk" })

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
