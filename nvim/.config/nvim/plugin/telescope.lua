vim.pack.add({
  "https://github.com/nvim-telescope/telescope.nvim"
})

vim.pack.add({
  "https://github.com/nvim-telescope/telescope-ui-select.nvim"
})


vim.keymap.set("n", "<leader>sf", ":Telescope find_files<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>ff", ":Telescope live_grep<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fb", ":Telescope buffers<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fh", ":Telescope help_tags<CR>", { noremap = true, silent = true })


require("telescope").setup({
  defaults = {
    file_ignore_patterns = {
      "node_modules/.*",
      "miniconda3/.*",
      "%.git/",
      "%.jpg",
      "%.png",
    },
    mappings = {
      i = {
        ["<C-d>"] = require("telescope.actions").delete_buffer,
      },
      n = {
        ["<C-d>"] = require("telescope.actions").delete_buffer,
      }
    }
  },
  extensions = {
    ["ui-select"] = {
      require("telescope.themes").get_dropdown({
        -- even more opts
      }),
    },
  },
})

require("telescope").load_extension("ui-select")
