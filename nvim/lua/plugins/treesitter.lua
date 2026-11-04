vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local kind = ev.data.kind
    if ev.data.spec.name == "nvim-treesitter" and (kind == "install" or kind == "update") then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

local languages = {
  "rust", "python", "c", "cpp", "toml", "lua", "markdown",
  "markdown_inline", "yaml", "javascript", "typescript", "bash",
  "html", "gitattributes", "gitcommit", "gitignore", "make",
  "vim", "vimdoc"
}

-- Setup nvim-treesitter core
require("nvim-treesitter.config").setup({
  ensure_installed = languages,
})

-- Enable highlighting via autocommand for supported filetypes
vim.api.nvim_create_autocmd("FileType", {
  pattern = languages,
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
