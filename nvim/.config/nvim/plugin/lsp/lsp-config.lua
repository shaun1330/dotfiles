vim.pack.add{
  { src = 'https://github.com/neovim/nvim-lspconfig' },
}

vim.lsp.enable({
  "lua_ls",
  "bashls",
  "biome",
  "ruff",
  "pyright",
})


vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
