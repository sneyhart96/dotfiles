return {
  "neovim/nvim-lspconfig",
  config = function()
    -- Define LSP servers and their configs
    local servers = {
      zls = {},
      --clangd  = {},
    }

    -- Register servers via vim.lsp.config
    for name, cfg in pairs(servers) do
      vim.lsp.config(name, cfg)
      vim.lsp.enable(name)
    end

    -- Keymaps for LSP using LspAttach autocmd
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local bufnr = args.buf
        local opts = { noremap=true, silent=true, buffer=bufnr }

        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
        vim.keymap.set('n', '<Leader>rn', vim.lsp.buf.rename, opts)
      end,
    })
  end
}
