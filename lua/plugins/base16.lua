return {
  "RRethy/base16-nvim",
  event = "VimEnter",
  config = function()
    local ok, matugen = pcall(require, "matugen")
    if not ok then
      return
    end

    matugen.setup()

    vim.api.nvim_create_autocmd("User", {
      group = vim.api.nvim_create_augroup("NoctaliaThem", { clear = true }),
      pattern = "LazyLoad",
      callback = function(event)
        if event.data == "telescope.nvim" then
          require("matugen").setup()
        end
      end,
    })
  end,
}
