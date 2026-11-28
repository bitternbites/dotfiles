vim.pack.add({ "https://github.com/folke/sidekick.nvim" })

vim.keymap.set("n", "<tab>", function()
  if not require("sidekick").nes_jump_or_apply() then
    return "<Tab>"
  end
end, { expr = true, desc = "Sidekick NES Jump/Apply" })

-- Always start a new session of the picked tool, bypassing sidekick's attach picker.
vim.keymap.set("n", "<leader>s", function()
  vim.ui.select({ "claude", "copilot", "antigravity", "gemma" }, { prompt = "Sidekick CLI:" }, function(choice)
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
      -- snap nvim sets LD_LIBRARY_PATH, which breaks the fsl-auto SDK for `make build`
      -- hide tmux so claude sends plain OSC 52 (nvim's :terminal can't parse tmux passthrough)
      claude = { env = { LD_LIBRARY_PATH = false, TMUX = false, TERM_PROGRAM = false } },
      copilot = {},
      antigravity = { cmd = { "agy" } },
      gemma = { cmd = { "ollama", "run", "gemma3:4b" } },
    },
  },
})
