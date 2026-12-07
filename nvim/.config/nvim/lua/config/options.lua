vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.clipboard:append("unnamedplus")
vim.opt.path:append("**")
vim.opt.wildmenu = true
vim.opt.wildoptions:remove("pum")

vim.diagnostic.config({
  virtual_text = true,
  signs = false,
  underline = true,
  update_in_insert = false,
})

vim.opt.guicursor = ""

vim.opt.signcolumn = "no"
vim.opt.relativenumber = false
vim.opt.wrap = false
vim.opt.smartindent = true
vim.opt.termguicolors = true
