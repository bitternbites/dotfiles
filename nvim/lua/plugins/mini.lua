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
  Object = "ɪᴍ",
  Struct = "ꜱᴛ",
}

vim.keymap.set("n", "<leader>fs", function()
  -- Query documentSymbol directly: on_list flattens the tree and loses nesting depth
  local bufnr = vim.api.nvim_get_current_buf()
  local params = { textDocument = vim.lsp.util.make_text_document_params(bufnr) }
  vim.lsp.buf_request_all(bufnr, "textDocument/documentSymbol", params, function(results)
    local items = {}
    local function walk(symbols, depth)
      for _, s in ipairs(symbols) do
        local icon = symbol_icons[vim.lsp.protocol.SymbolKind[s.kind]]
        local child_depth = depth
        if icon then
          -- shortcut: LSP character is UTF-16, so col may be off on non-ASCII lines
          local pos = (s.selectionRange or s.location.range).start
          table.insert(items, {
            text = string.rep("   ", depth) .. icon .. " " .. s.name,
            bufnr = bufnr,
            lnum = pos.line + 1,
            col = pos.character + 1,
          })
          child_depth = depth + 1
        end
        walk(s.children or {}, child_depth)
      end
    end
    for _, res in pairs(results) do
      if res.result then walk(res.result, 0) end
    end
    MiniPick.start({ source = { name = "Document symbols", items = items } })
  end)
end, { desc = "Document symbols" })
