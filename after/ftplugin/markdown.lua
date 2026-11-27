
-- NOTE: spell check is defined in autocmds.lua to work with LazyVim.

-- Disable diagnostics by default.
vim.diagnostic.enable(false)

vim.cmd('setlocal wrap nospell')

-- Doesn't currently work properly with latest Nvim.
-- vim.schedule(function()
--   -- Use plugin to make define width of wrapped text.
--   if vim.fn.exists(":Wrapwidth") == 2 then
--     -- Color column doens't work with wrapped lines.
--     vim.opt_local.colorcolumn = ""
--     vim.cmd("Wrapwidth 90")
--   end
-- end)
