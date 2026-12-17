-- Restore JSONC comment options after every FileType load.
vim.bo.commentstring = "// %s"
vim.bo.comments = "sO:* -,mO:*  ,exO:*/,s1:/*,mb:*,ex:*/,://"

-- The built-in ftplugin guard must also reset when the filetype is reloaded.
vim.b.undo_ftplugin = (vim.b.undo_ftplugin or "setlocal commentstring< comments<") .. " | unlet! b:did_ftplugin_jsonc"
