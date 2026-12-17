-- Initialize the built-in context-aware comments before the first cursor move.
vim.api.nvim_exec_autocmds("CursorMoved", { group = "Astro", buffer = 0, modeline = false })

vim.b.undo_ftplugin = (vim.b.undo_ftplugin or "") .. " | autocmd! Astro * <buffer>"
