-- test

if vim.version().minor < 12 then
    print('neovim is < 0.12')

    vim.o.loadplugins = false
    return 1
end

require('options')
require('remap')

vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    callback = function()
        vim.hl.on_yank()
    end,
})

vim.cmd('packadd! nohlsearch')

vim.pack.add({
    'https://github.com/folke/tokyonight.nvim',

    'https://github.com/neovim/nvim-lspconfig',
    'https://github.com/nvim-treesitter/nvim-treesitter',
    {
        src = 'https://github.com/saghen/blink.cmp',
        version = 'v1.10.2'
    },

    'https://github.com/nvim-mini/mini.icons',
    'https://github.com/wakatime/vim-wakatime',
})
