vim.api.nvim_create_autocmd("FileType", {
  pattern = "cs",
  once = true,
  callback = function()
    require("roslyn").setup({
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })
  end,
})
