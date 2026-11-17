vim.pack.add({
  "https://github.com/echasnovski/mini.files",
  "https://github.com/echasnovski/mini.pick",
  "https://github.com/echasnovski/mini.extra",
})

require("mini.files").setup()
require("mini.pick").setup()
require("mini.extra").setup()

vim.keymap.set("n", "<leader>e", function()
  if not MiniFiles.close() then
    local path = vim.api.nvim_buf_get_name(0)
    MiniFiles.open(vim.uv.fs_stat(path) and path or nil)
  end
end, { desc = "MiniFiles" })

-- Same kinds and small-caps prefixes as the old aerial setup; other kinds are hidden
local symbol_icons = {
  Class = "ᴄʟ",
  Constructor = "ᴄᴛ",
  Enum = "ᴇᴍ",
  Field = "ꜰᴅ",
  Function = "ꜰɴ",
  Interface = "ɪꜰ",
  Method = "ᴍᴛ",
  Module = "ᴍᴅ",
  Object = " -",
  Struct = "ꜱᴛ",
}

vim.keymap.set("n", "<leader>fs", function()
  vim.lsp.buf.document_symbol({
    on_list = function(list)
      local items = {}
      for _, item in ipairs(list.items) do
        local icon = symbol_icons[item.kind]
        if icon then
          -- item.text is "[Kind] name"
          item.text = icon .. " " .. item.text:gsub("^%[%w+%] ", "")
          item.path = item.filename
          table.insert(items, item)
        end
      end
      MiniPick.start({ source = { name = "Document symbols", items = items } })
    end,
  })
end, { desc = "Document symbols" })
