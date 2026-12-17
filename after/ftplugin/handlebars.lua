vim.bo.commentstring = "{{!-- %s --}}"
vim.bo.comments = "s:{{!--,m:    ,e:--}}"
local undo = "setlocal commentstring< comments<"
if vim.b.undo_ftplugin and vim.b.undo_ftplugin ~= "" then
  undo = vim.b.undo_ftplugin .. " | " .. undo
end
vim.b.undo_ftplugin = undo
