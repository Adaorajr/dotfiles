require("mason").setup({
  registries = {
    "github:Crashdummyy/mason-registry",
    "github:mason-org/mason-registry",
  },
})

require("mason-lspconfig").setup({
  ensure_installed = { "lua_ls", "vtsls", "vue_ls", "pyright" },
})

vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

vim.lsp.config("pyright", {
  settings = { python = { analysis = { typeCheckingMode = "off" } } },
  before_init = function(_, config)
    local venv = vim.fs.find("venv_global", { path = config.root_dir, upward = true, type = "directory" })[1]
    local python = venv and (venv .. "/bin/python")
    if python and vim.uv.fs_stat(python) then
      config.settings.python = config.settings.python or {}
      config.settings.python.pythonPath = python
    end
  end,
})

vim.lsp.config("vtsls", {
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
  settings = {
    vtsls = {
      tsserver = {
        globalPlugins = {
          {
            name = "@vue/typescript-plugin",
            location = vim.fn.stdpath("data")
              .. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
            languages = { "vue" },
            configNamespace = "typescript",
          },
        },
      },
    },
  },
})
