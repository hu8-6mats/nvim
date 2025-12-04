local lazy = require('lazy')

lazy.setup({
    -- Theme
    {
        'Mofiqul/vscode.nvim',
        version = '*',
    },
    -- Interface
    {
        'akinsho/toggleterm.nvim',
        version = '*',
    },
    {
        'akinsho/bufferline.nvim',
        version = '*',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
    },
    {
        'nvim-lualine/lualine.nvim',
        version = '*',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
    },
    {
        'nvim-tree/nvim-tree.lua',
        version = '*',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
    },
},
{
    rocks = { enabled = false },
})
