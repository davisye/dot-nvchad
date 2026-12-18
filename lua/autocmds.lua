require "nvchad.autocmds"

local tools = require "configs.tools"

vim.api.nvim_create_user_command("MasonInstallTools", tools.install_mason, {
  desc = "Install missing Mason tools from this configuration",
})

vim.api.nvim_create_autocmd("UIEnter", {
  once = true,
  callback = function()
    vim.schedule(tools.install_mason)
    vim.schedule(tools.install_parsers)
  end,
})
