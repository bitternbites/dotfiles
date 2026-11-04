vim.pack.add({ "https://github.com/stevearc/aerial.nvim" })

vim.keymap.set("n", "<leader>yl", function()
  require("aerial").toggle()
end)
vim.keymap.set("n", "[s", function()
  require("aerial").next(-1)
end)
vim.keymap.set("n", "]s", function()
  require("aerial").next(1)
end)

require("aerial").setup({
  manage_folds = true,
  layout = {
    max_width = 30,
    min_width = 30,
    default_direction = "right",
    placement = "edge",
  },
  filter_kind = {
    "Class",
    "Constructor",
    "Enum",
    "Field",
    "Function",
    "Interface",
    "Method",
    "Module",
    "Object",
    "Struct",
  },
  icons = {
    Collapsed = " ▷",
    Class = "ᴄʟ",
    Enum = "ᴇᴍ",
    Field = "ꜰᴅ",
    Function = "ꜰɴ",
    Interface = "ɪꜰ",
    Method = "ᴍᴛ",
    Module = "ᴍᴅ",
    Object = " -",
    Struct = "ꜱᴛ",
  },
})
