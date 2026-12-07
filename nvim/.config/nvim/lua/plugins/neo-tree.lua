require("neo-tree").setup({
  default_component_configs = {
    icon = {
      folder_closed = "›",
      folder_open = "⌄",
      folder_empty = "·",
    },
  },
})

vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle file tree" })
