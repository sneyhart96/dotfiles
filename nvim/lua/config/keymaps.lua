local map = vim.keymap.set

vim.g.mapleader = " "

map("n", " ", "<Nop>", {silent = true})
map("n", "s", "<Nop>", {silent = true})

map("n", "<leader>sv", ":vsplit<CR>")
map("n", "<leader>sh", ":split<CR>")
map("n", "<leader>sc", "<C-w>c")

local openterm = function()
  vim.cmd("botright 15split | terminal")
end

--map("n", "<leader>t", openterm, { desc = "Open terminal in 25% horizontal split" })
map("t", "<Esc><Esc>", [[<C-\><C-n>]], {desc = "Exit terminal mode"})

map("n", "<leader>h", "<C-w>h")
map("n", "<leader>j", "<C-w>j")
map("n", "<leader>k", "<C-w>k")
map("n", "<leader>l", "<C-w>l")
