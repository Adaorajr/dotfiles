-- Install once with `:MasonInstall roslyn`.
vim.lsp.config("roslyn", {
  cmd = { vim.fn.stdpath("data") .. "/mason/bin/roslyn-language-server", "--stdio" },
  on_attach = function(client, bufnr)
    if client.server_capabilities.inlayHintProvider then
      vim.lsp.inlay_hint.enable(false, { bufnr = bufnr })
    end
  end,
  settings = {
    ["csharp|code_lens"] = {
      dotnet_enable_references_code_lens = true,
      dotnet_enable_tests_code_lens = true,
    },
    ["csharp|completion"] = {
      dotnet_provide_regex_completions = true,
      dotnet_show_completion_items_from_unimported_namespaces = true,
      dotnet_show_name_completion_suggestions = true,
    },
    ["csharp|background_analysis"] = {
      dotnet_analyzer_diagnostics_scope = "fullSolution",
      dotnet_compiler_diagnostics_scope = "fullSolution",
    },
    ["csharp|formatting"] = { dotnet_organize_imports_on_format = true },
  },
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "cs", "cshtml", "razor" },
  once = true,
  callback = function()
    require("roslyn").setup({ filewatching = "auto", broad_search = true })
  end,
})
