vim.pack.add({ "https://github.com/williamboman/mason.nvim" })

tools = {
  "rust-analyzer",
  "python-lsp-server",
  "clangd",
}

require("mason").setup()

vim.api.nvim_create_autocmd("UIEnter", {
  once = true,
  callback = function()
    local mr = require("mason-registry")
    for _, tool in ipairs(tools) do
      local p = mr.get_package(tool)
      if not p:is_installed() then
        p:install()
      end
    end
  end,
})
