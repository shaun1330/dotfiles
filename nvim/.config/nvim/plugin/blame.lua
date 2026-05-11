vim.pack.add(
  {"https://github.com/FabijanZulj/blame.nvim"}
)

require('blame').setup()
vim.keymap.set("n", "<leader>gb", ":BlameToggle<CR>")
