return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter.configs").setup({
			ensure_installed = { "lua", "rust", "zig", "python", "json", "bash", "c", "cpp" },
			highlight = { enable = true },
		})
	end
}
