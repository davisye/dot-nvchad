**This repo is supposed to be used as config by NvChad users!**

- The main nvchad repo (NvChad/NvChad) is used as a plugin by this repo.
- So you just import its modules , like `require "nvchad.options" , require "nvchad.mappings"`
- So you can delete the .git from this repo ( when you clone it locally ) or fork it :)

# Credits

1. Lazyvim starter https://github.com/LazyVim/starter as nvchad's starter was inspired by Lazyvim's . It made a lot of things easier!

# 本机使用说明

这份配置基于 NvChad，当前常用的编辑、搜索和语言服务都已经接好。

## 常用快捷键

- `Space` 是 `Leader`
- `Ctrl+n`：打开或关闭 `nvim-tree`
- `Space+e`：聚焦到 `nvim-tree`
- `Space+ff`：用 Telescope 查找文件
- `Space+fa`：用 Telescope 查找所有文件，包括隐藏文件
- `Space+fw`：用 Telescope 在项目里全文搜索
- `Space+fb`：用 Telescope 切换 buffer
- `Space+fo`：打开最近文件
- `Space+fh`：搜索帮助文档
- `Space+fm`：格式化当前文件
- `Space+x`: 关闭当前buffer

## Telescope

最常用的是文件查找和全文搜索：

- 按 `Space+ff`
- 输入文件名的一部分
- 用 `j/k` 选择结果
- 回车打开

如果要搜代码内容：

- 按 `Space+fw`
- 输入关键字
- 回车跳到匹配位置

如果要找隐藏文件，比如 `.env`、`.gitignore`、配置文件：

- 按 `Space+fa`

## nvim-tree

`nvim-tree` 适合看项目目录结构。

- `Ctrl+n` 打开或关闭目录树
- `Space+e` 把焦点切到目录树
- `Enter` 打开文件
- `a` 新建文件或目录
- `r` 重命名
- `d` 删除

## LSP

当前已经启用的语言服务包括：

- `lua_ls`
- `basedpyright`
- `ruff`
- `gopls`
- `clangd`
- `bashls`
- `marksman`
- `yamlls`
- `taplo`
- `eslint`
- `tailwindcss`
- `emmet_language_server`
- `vtsls`

LSP 的作用主要是：

- 跳转定义
- 查找引用
- 看诊断
- 重命名符号

用 :checkhealth vim.lsp 查看当前链接的语言服务。

## 格式化

当前由 `conform.nvim` 负责格式化，保存时会自动尝试格式化。

- `lua`：`stylua`，没有安装时会回退到 LSP
- JS/TS（含 JSX/TSX）、HTML/Angular、Vue、CSS/Less/SCSS/PostCSS、JSON/JSONC/JSON5、YAML、Markdown/MDX、GraphQL、Handlebars：优先 `prettierd`，没有时回退 `prettier`；外部格式化器都不可用时才回退到 LSP
- JSONC 格式化固定使用 `trailingComma: "none"`，与 `jsonls` 的尾随逗号诊断保持一致；JS/TS 等仍遵循项目的 Prettier 配置
- ESLint 保留诊断与手动 `:LspEslintFixAll`，保存时由 Conform 统一格式化
- Svelte、Astro 等需要额外 Prettier 插件的语言暂不强制交给 `prettierd`
- `go`：`gofumpt`
- `python`：`ruff_format`
- `c` / `cpp` / `objc` / `objcpp`：`clang-format`

## 主题

现在采用 Noctalia 根据壁纸生成 lua/matugen.lua，Neovim 启动时应用配色。
