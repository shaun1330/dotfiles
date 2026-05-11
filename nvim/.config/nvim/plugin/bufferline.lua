vim.pack.add({
  "https://github.com/akinsho/bufferline.nvim"
})

require("bufferline").setup(
  {
			options = {
				seperator_style = "slant",
				offsets = { { filetype = "NvimTree", text = "", padding = 1 } },
			},
  }
)
