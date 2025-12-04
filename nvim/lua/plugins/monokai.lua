return {
  {
    "gthelding/monokai-pro.nvim",
		priority = 1000,
    config = function()
      require("monokai-pro").setup({
        filter = "ristretto",
      })
      vim.cmd("colorscheme monokai-pro")
    end,
  },
}
