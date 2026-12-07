vim.g.mapleader = " "
vim.keymap.set("n", "<leaderpv", vim.cmd.Ex)
vim.keymap.set({ "n", "i", "v", "c", "s", "o" }, "<C-c>", "<Esc>", { desc = "Escape" })
vim.keymap.set("n", "gd", function()
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
    if client:supports_method("textDocument/definition", 0) then
      vim.lsp.buf.definition()
      return
    end
  end
  vim.cmd("normal! gd")
end, { desc = "Go to definition" })
vim.keymap.set("n", "<leader>pf", function()
  require("telescope.builtin").find_files({ previewer = false })
end, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", function()
  require("telescope.builtin").live_grep()
end, { desc = "Find text in project" })
vim.keymap.set("n", "<leader>gs", "<cmd>Git<CR>", { desc = "Git status" })

vim.keymap.set("x", "p", [["_dP]], { desc = "Paste over selection without losing yanked text" })

vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete without yanking" })

vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("n", "<C-c>", ":nohl<CR>", { desc = "Clear search highlighting", silent = true })

vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "move down in buffer with cursor centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "move up in buffer with cursor centered" })

vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result cursor centered" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result cursor centered" })

vim.keymap.set("n", "==", function()
  if #vim.lsp.get_clients({ bufnr = 0 }) > 0 then
    vim.lsp.buf.format()
  else
    vim.cmd("normal! ==")
  end
end, { desc = "Format file" })

vim.keymap.set("v", "=", function()
  if #vim.lsp.get_clients({ bufnr = 0 }) > 0 then
    vim.lsp.buf.format({
      range = {
        ["start"] = vim.api.nvim_buf_get_mark(0, "<"),
        ["end"] = vim.api.nvim_buf_get_mark(0, ">"),
      },
    })
  else
    vim.cmd("normal! =")
  end
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)
end, { desc = "Format selection" })
