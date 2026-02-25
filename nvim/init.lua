print("Tawa Bonda Ready")

--lazy.lua package manager
require("config.lazy")

--copies y to clipboard
vim.opt.clipboard = "unnamedplus"

--Relative line numbering 
vim.opt.number = true
vim.opt.relativenumber = true

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})
