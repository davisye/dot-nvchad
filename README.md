** 这是Davis fork 的 NvChad starter 仓库并用于 dotfile。**

# 本机使用说明

这份配置基于 NvChad，当前常用的编辑、搜索和语言服务都已经接好。

## 在新机器安装

先安装 Neovim 0.12 或更新的版本，以及 Git、curl、tar、gzip 和 unzip。Mason 的工具清单还用到 Node.js（含 npm）、Python（含 pip）和 Go。Tree-sitter 解析器需要 0.26.1 或更新的 `tree-sitter-cli` 和 C 编译器。Arch Linux 可以运行：

```bash
sudo pacman -S --needed neovim git curl tar gzip unzip nodejs npm python python-pip go gcc tree-sitter-cli ripgrep fd
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}"
git clone https://github.com/davisye/dot-nvchad.git "${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
nvim
```

首次打开时，Lazy 根据 `lazy-lock.json` 安装插件，Mason 补装 [工具清单](lua/configs/tools.lua) 中缺失的包，Tree-sitter 补装 CSS、HTML 和 Python 解析器。等 `:Mason` 里安装完成后，重新打开正在编辑的文件，让语言服务连接。缺失的工具使用 Mason registry 当前提供的版本，已安装的工具会保留。

安装依赖后可以用 `:MasonInstallTools` 重试，只补缺失项。无界面安装可以运行 `nvim --headless '+MasonInstallTools' +qa`。用 `:MasonLog` 查看失败原因，用 `:TSInstall css html python` 补装解析器。

`rustfmt` 随 Rust 工具链安装。Java 语言服务需要单独安装和配置。Noctalia 的配色由启用的 Neovim 模板生成。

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
- `Ctrl+n/p`: 切换选取结果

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
