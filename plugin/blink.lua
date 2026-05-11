local pkg = require('blink.cmp')

pkg.setup({
    keymap = { preset = 'default' },
    fuzzy = { implementation = 'prefer_rust' }
})
