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

-- Install missing parsers and queries; nvim-treesitter main has no ensure_installed
require("nvim-treesitter").install(languages)

-- Enable highlighting via autocommand for supported filetypes
vim.api.nvim_create_autocmd("FileType", {
  pattern = languages,
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- Restart highlighting when a buffer is read again, as a reload may leave it detached
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function(ev)
    if vim.tbl_contains(languages, vim.bo[ev.buf].filetype) then
      pcall(vim.treesitter.start, ev.buf)
    end
  end,
})
