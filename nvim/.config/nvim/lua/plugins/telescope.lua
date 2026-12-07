require("telescope").setup({
  defaults = {
    selection_caret = "➜ ",
    path_display = { "truncate" },
    sorting_strategy = "ascending",
    layout_config = {
      horizontal = { prompt_position = "top", preview_width = 0.55 },
      width = 0.87,
      height = 0.80,
    },
  },
  pickers = {
    find_files = { theme = "dropdown", previewer = false },
    git_files = { previewer = false },
  },
})

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>pf", builtin.git_files, { desc = "Find git files" })
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help tags" })
vim.keymap.set("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })
vim.keymap.set("n", "<leader>fc", builtin.grep_string, { desc = "Find word under cursor" })
