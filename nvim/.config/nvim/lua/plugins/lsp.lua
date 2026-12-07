require("mason").setup({
  registries = {
    "github:Crashdummyy/mason-registry",
    "github:mason-org/mason-registry",
  },
})

require("mason-lspconfig").setup({
  ensure_installed = {
    "lua_ls",
    "ts_ls",
    "pyright",
  },
})

local capabilities = require("cmp_nvim_lsp").default_capabilities()

for _, server in ipairs({ "lua_ls", "ts_ls", "pyright" }) do
  vim.lsp.config(server, {
    capabilities = capabilities,
  })
  vim.lsp.enable(server)
end
