local vscode = require('vscode')
local vscode_color = require('vscode.colors').get_colors()
local toggleterm = require('toggleterm')
local devicons = require('nvim-web-devicons')
local bufferline = require('bufferline')
local lualine = require('lualine')
local nvim_tree = require('nvim-tree')
local nvim_tree_api = require('nvim-tree.api')

vscode.setup {
    color_overrides = {
        vscLineNumber = '#FFFFFF',
    },
    disable_nvimtree_bg = true,
    group_overrides = {
        Cursor = {
            fg=vscode_color.vscDarkBlue,
            bg=vscode_color.vscLightGreen,
            bold=true
        },
    },
    italic_comments = true,
    style = 'dark',
    transparent = true,
    underline_links = true,
}

toggleterm.setup {
    autochdir = true,
    close_on_exit = true,
    direction = 'float',
    float_opts = {
        border = 'double',
        winblend = 5,
    },
    open_mapping = [[<C-s>]],
    start_in_insert = true,
}

bufferline.setup {
    options = {
        color_icons = true,
        diagnostics = 'nvim_lsp',
        numbers = 'both',
        offsets = {
            {
                filetype = 'NvimTree',
                text = 'File Explorer',
                text_align = 'left',
            },
        },
        separator_style = 'thin',
        show_buffer_icons = true,
        tab_size = 20,

        get_element_icon = function(opts)
            return devicons.get_icon(opts.filename, opts.filetype)
        end,
    },
}

lualine.setup {
    options = {
        theme = 'vscode',
    },
}

nvim_tree.setup {
    filters = {
        custom = { '.DS_Store' },
        dotfiles = false,
    },
    git = {
        enable = true,
        ignore = false,
    },
    hijack_directories = {
        enable = false,
    },
    renderer = {
        group_empty = false,
        highlight_git = true,
        icons = {
            show = {
                git = false,
            },
        },
    },
    update_focused_file = {
        enable = true,
    },
    view = {
        adaptive_size = true,
        side = 'left',
        width = 50,
    },
    sort_by = 'case_sensitive',
}

nvim_tree_api.tree.toggle(false, true)

vim.cmd.colorscheme 'vscode'
vim.cmd [[
    highlight NvimTreeExecFile guibg=#444444
    highlight NvimTreeFolderName guifg=#FFFFFF
    highlight NvimTreeOpenedFolderName gui=bold
    highlight NvimTreeEmptyFolderName guifg=#CC0000
    highlight NvimTreeGitDirty guifg=#9ECE6A
    highlight NvimTreeGitNew guifg=#7AA2F7
    highlight NvimTreeGitDeleted guifg=#FF9E64
]]
