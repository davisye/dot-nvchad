local M = {}

local mason_packages = {
  "basedpyright",
  "bash-language-server",
  "clang-format",
  "clangd",
  "codelldb",
  "css-lsp",
  "debugpy",
  "docker-compose-language-service",
  "dockerfile-language-server",
  "emmet-language-server",
  "eslint-lsp",
  "eslint_d",
  "gofumpt",
  "gopls",
  "html-lsp",
  "json-lsp",
  "kdlfmt",
  "lua-language-server",
  "marksman",
  "prettierd",
  "ruff",
  "rust-analyzer",
  "shellcheck",
  "shfmt",
  "stylua",
  "tailwindcss-language-server",
  "taplo",
  "vtsls",
  "yaml-language-server",
}

M.parsers = { "css", "html", "python" }

function M.install_mason()
  local registry = require "mason-registry"
  local missing = vim.tbl_filter(function(package)
    return not registry.is_installed(package)
  end, mason_packages)

  if #missing > 0 then
    vim.cmd.MasonInstall { args = missing }
  end
end

function M.install_parsers()
  if vim.fn.executable "tree-sitter" == 1 then
    require("nvim-treesitter").install(M.parsers)
  end
end

return M
