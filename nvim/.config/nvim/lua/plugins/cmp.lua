local cmp = require("cmp")

cmp.setup({
  completion = {
    autocomplete = false,
  },

  snippet = {
    expand = function(args)
      vim.snippet.expand(args.body)
    end,
  },

  mapping = {
    ["<C-n>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
        return
      end

      local has_lsp_completion = false
      for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
        if client:supports_method("textDocument/completion", 0) then
          has_lsp_completion = true
          break
        end
      end

      if has_lsp_completion then
        cmp.complete({ config = { sources = { { name = "nvim_lsp" } } } })
      else
        fallback()
      end
    end, { "i" }),
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
  },

  sources = {
    { name = "nvim_lsp" },
  },
})
