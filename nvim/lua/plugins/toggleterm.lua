return {
	"akinsho/toggleterm.nvim",
	config = function()
		require("toggleterm").setup({
			open_mapping = "<leader><C-t>",
			direction = "horizontal",
			size = function()
				return math.floor(vim.o.lines * 0.25)
			end,
			persist_size = true,
			persist_mode = true,
		})
	end
}

