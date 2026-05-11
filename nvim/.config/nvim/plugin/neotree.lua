vim.pack.add({
  {
    src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
    version = vim.version.range('3')
  },
  -- dependencies
  "https://github.com/nvim-lua/plenary.nvim",
 "https://github.com/MunifTanjim/nui.nvim",
  -- optional, but recommended
  "https://github.com/nvim-tree/nvim-web-devicons",
})

require("neo-tree").setup({
			filesystem = {
				follow_current_file = {
          enabled = true
        },
				use_libuv_file_watcher = true,
				filtered_items = {
					hide_dotfiles = false,
					hide_gitignore = false,
				},
			},
			buffers = {
				follow_current_file = {
          enabled = true
        },
			},
			window = {
				mappings = {
					["cr"] = "open",
					["C-t"] = "open_tabnew",
					["C-v"] = "open_vsplit",
				},
			},
		}
)

vim.keymap.set("n", "<C-n>", ":Neotree filesystem reveal left<CR>", {})
