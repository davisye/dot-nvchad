local nvchad_lsp = require "nvchad.configs.lspconfig"

nvchad_lsp.defaults()

local function enable(server, opts)
  if opts then
    vim.lsp.config(server, opts)
  end

  vim.lsp.enable(server)
end

enable("lua_ls", {
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",
      },
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.fn.expand "$VIMRUNTIME/lua",
          vim.fn.stdpath "data" .. "/lazy/ui/nvchad_types",
          vim.fn.stdpath "data" .. "/lazy/lazy.nvim/lua/lazy",
        },
      },
      telemetry = {
        enable = false,
      },
    },
  },
})

enable("basedpyright")
enable("ruff")
enable("gopls")
enable("clangd")
enable("bashls")
enable("marksman")
enable("yamlls", {
  settings = {
    redhat = {
      telemetry = {
        enabled = false,
      },
    },
    yaml = {
      format = {
        enable = true,
      },
      schemaStore = {
        enable = true,
      },
      schemas = {
        ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
        ["https://raw.githubusercontent.com/yannh/kubernetes-json-schema/refs/heads/master/v1.32.1-standalone-strict/all.json"] = "/*.k8s.yaml",
      },
    },
  },
})
enable("jsonls")
enable("taplo")
-- Keep diagnostics and manual LspEslintFixAll; Conform owns formatting on save.
enable("eslint")
enable("dockerls", {
  filetypes = { "dockerfile" },
})
enable("docker_compose_language_service")
enable("tailwindcss")
enable("emmet_language_server")
enable("vtsls")
enable("html")
enable("cssls")
