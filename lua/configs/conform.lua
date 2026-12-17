local function prettier_args(_, ctx)
  -- Match jsonls diagnostics without changing trailing commas in JS/TS.
  if vim.bo[ctx.buf].filetype == "jsonc" then
    return { "--trailing-comma=none" }
  end

  return {}
end

local options = {
  formatters_by_ft = {
    lua = function(bufnr)
      if require("conform").get_formatter_info("stylua", bufnr).available then
        return { "stylua" }
      end

      return {}
    end,
    javascript = { "prettierd", "prettier", stop_after_first = true },
    javascriptreact = { "prettierd", "prettier", stop_after_first = true },
    typescript = { "prettierd", "prettier", stop_after_first = true },
    typescriptreact = { "prettierd", "prettier", stop_after_first = true },
    html = { "prettierd", "prettier", stop_after_first = true },
    htmlangular = { "prettierd", "prettier", stop_after_first = true },
    vue = { "prettierd", "prettier", stop_after_first = true },
    css = { "prettierd", "prettier", stop_after_first = true },
    less = { "prettierd", "prettier", stop_after_first = true },
    scss = { "prettierd", "prettier", stop_after_first = true },
    postcss = { "prettierd", "prettier", stop_after_first = true },
    json = { "prettierd", "prettier", stop_after_first = true },
    jsonc = { "prettierd", "prettier", stop_after_first = true },
    json5 = { "prettierd", "prettier", stop_after_first = true },
    graphql = { "prettierd", "prettier", stop_after_first = true },
    handlebars = { "prettierd", "prettier", stop_after_first = true },
    yaml = { "prettierd", "prettier", stop_after_first = true },
    ["yaml.docker-compose"] = { "prettierd", "prettier", stop_after_first = true },
    ["yaml.gitlab"] = { "prettierd", "prettier", stop_after_first = true },
    ["yaml.helm-values"] = { "prettierd", "prettier", stop_after_first = true },
    markdown = { "prettierd", "prettier", stop_after_first = true },
    mdx = { "prettierd", "prettier", stop_after_first = true },
    ["markdown.mdx"] = { "prettierd", "prettier", stop_after_first = true },
    kdl = { "kdlfmt" },
    go = { "gofumpt" },
    python = { "ruff_format" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    objc = { "clang-format" },
    objcpp = { "clang-format" },
    rust = { "rustfmt" },
  },

  formatters = {
    prettierd = { append_args = prettier_args },
    prettier = { append_args = prettier_args },
  },

  default_format_opts = {
    lsp_format = "fallback",
  },

  format_on_save = {
    lsp_format = "fallback",
    timeout_ms = 500,
  },
}

return options
