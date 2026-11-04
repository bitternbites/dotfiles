vim.pack.add({ "https://github.com/folke/sidekick.nvim" })

-- Ensures `target` is a symlink pointing at `source`, (re)creating it if
-- missing or stale. Used to expose skills kept in this nvim config to
-- Copilot CLI's skills directory (~/.copilot/skills).
local function ensure_skill_symlink(source, target)
  local stat = vim.uv.fs_lstat(target)
  if stat then
    if stat.type ~= "link" then
      vim.notify(("sidekick: %s already exists and is not a symlink"):format(target), vim.log.levels.WARN)
      return
    end
    if vim.uv.fs_readlink(target) == source then
      return -- already correct
    end
    vim.uv.fs_unlink(target)
  end

  vim.fn.mkdir(vim.fs.dirname(target), "p")
  local ok, err = vim.uv.fs_symlink(source, target)
  if not ok then
    vim.notify(("sidekick: failed to symlink %s -> %s: %s"):format(target, source, err), vim.log.levels.ERROR)
  end
end

vim.keymap.set("n", "<tab>", function()
  if not require("sidekick").nes_jump_or_apply() then
    return "<Tab>"
  end
end, { expr = true, desc = "Sidekick NES Jump/Apply" })

-- Always start a new session of the picked tool, bypassing sidekick's attach picker.
vim.keymap.set("n", "<leader>s", function()
  vim.ui.select({ "copilot", "claude", "gemini" }, { prompt = "Sidekick CLI:" }, function(choice)
    if not choice then
      return
    end
    local tool = require("sidekick.config").get_tool(choice)
    if not tool then
      vim.notify(("sidekick: unknown tool %s"):format(choice), vim.log.levels.ERROR)
      return
    end
    -- state.attach bypasses the public API, so backends must be registered first
    require("sidekick.cli.session").setup()
    require("sidekick.cli.state").attach({ tool = tool }, { show = true, focus = true })
  end)
end, { desc = "Sidekick pick CLI" })

require("sidekick").setup({
  nes = {
    enabled = true,
  },
  cli = {
    tools = {
      copilot = {},
      gemini = {},
      claude = {},
    },
  },
})

ensure_skill_symlink(
  vim.fn.stdpath("config") .. "/skills/docs-rs",
  vim.fn.expand("~/.copilot/skills/docs-rs")
)
