 return {
	"nvim-telescope/telescope.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local telescope = require("telescope.builtin")
		vim.keymap.set("n", "<leader>f", telescope.find_files)
		vim.keymap.set("n", "<leader>g", telescope.live_grep)
		vim.keymap.set("n", "<leader>b", telescope.buffers)
		vim.keymap.set("n", "<leader>q", telescope.quickfix)
	end
}
