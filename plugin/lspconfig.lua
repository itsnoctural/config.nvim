vim.lsp.enable({ 'emmylua_ls', 'zls' })

vim.api.nvim_create_autocmd('BufWritePre', {
    pattern = { '*.lua', '*.zig' },
    callback = function()
        vim.lsp.buf.format()
    end
})

vim.diagnostic.config({
    signs = false,
    virtual_text = true,
    update_in_insert = true,
})
