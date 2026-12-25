-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
vim.opt.autoindent = false
vim.opt.smartindent = false
vim.opt.cindent = false

vim.opt.tabstop = 4 -- how wide a tab looks
vim.opt.shiftwidth = 4 -- indentation size
vim.opt.softtabstop = 4 -- spaces when pressing Tab
vim.opt.expandtab = true -- use spaces instead of actual tabs

vim.g.autoformat = false -- disable auto-formatting on save

--vim.diagnostic.config({
--        virtual_text = false,
--})

--vim.notify = function() end
