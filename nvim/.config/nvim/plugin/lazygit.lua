vim.pack.add({
  "https://github.com/kdheepak/lazygit.nvim"
})

vim.keymap.set("n", "<leader>gg", ":LazyGit<CR>", { noremap = true, silent = true })


