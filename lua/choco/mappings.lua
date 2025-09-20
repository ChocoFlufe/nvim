local wk = require("which-key")
local hp = require("harpoon")

vim.g.mapleader = ' '

local opts = {
    buffer = nil,
    silent = true,
    noremap = true,
}

wk.add({
    -- Actions
    { '<leader>w',  '<cmd>w!<cr>',                        desc = 'Write',                            opts },
    { '<leader>q',  '<cmd>q<cr>',                         desc = 'Quit',                             opts },
    { '<leader>z',  '<cmd>q!<cr>',                        desc = 'Force exit',                       opts },
    { '<leader>e',  '<cmd>e<cr>',                         desc = 'Write sudo',                       opts },
    { '<c-;>',      '<esc>$a;',                           desc = 'Insert semi-colon at end of line', opts, mode = { 'n', 'i' } },
    { '<c-,>',      '<esc>$a,',                           desc = 'Insert comma at end of line',      opts, mode = { 'n', 'i' } },
    { '<leader>ta', '<cmd>ToggleAlternate<cr>',           desc = 'Toggle alternate',                 opts },

    -- Movement
    { 'H',          '_',                                  desc = 'Start of line',                    opts },
    { 'L',          '$',                                  desc = 'End of line',                      opts },
    { '<c-u>',      '<c-u>zz',                            desc = 'Scroll up half a page',            opts },
    { '<c-d>',      '<c-d>zz',                            desc = 'Scroll down half a page',          opts },
    { '<c-j>',      '<esc>j$a',                           desc = 'Go to next line',                  opts, mode = { 'n', 'i' } },
    { 'J',          'mzJ`z',                              desc = 'Move line below to current line',  opts },
    { 'J',          ":m '>+1<cr>gv=gv",                   desc = 'Move selection down',              opts, mode = 'v' },
    { 'K',          ":m '<-2<cr>gv=gv",                   desc = 'Move selection up',                opts, mode = 'v' },
    { 'n',          'nzzzv',                              desc = 'Next search term',                 opts },
    { 'N',          'Nzzzv',                              desc = 'Previous search term',             opts },

    -- Splits
    { '<leader>sh', '<cmd>vsplit<cr><c-w>w',              desc = 'Horizontal split',                 opts },
    { '<leader>sv', '<cmd>split<cr><c-w>w',               desc = 'Vertical split',                   opts },
    { '<leader>r',  '<c-w>w',                             desc = 'Switch split',                     opts },

    -- Buffers
    { '<c-h>',      '<cmd>bn<cr>',                        desc = 'Next buffer',                      opts, mode = { 'n', 'i', 'v', "t" } },
    { '<c-g>',      '<cmd>bp<cr>',                        desc = 'Previous buffer',                  opts, mode = { 'n', 'i', 'v', "t" } },
    { '<c-y>',      '<cmd>bd<cr>',                        desc = 'Next buffer',                      opts, mode = { 'n', 'i', 'v' } },

    -- UI
    { '<leader>nd', '<cmd>NoiceDismiss<cr>',              desc = "Dismiss noice notification",       opts },
    { "<leader>tt", "<cmd>Lspsaga term_toggle<cr>",       desc = "Toggle floating terminal",         opts },
    { "<esc>",      "<c-\\><c-n>",                        desc = "Escape terminal mode",             opts, mode = "t" },

    -- Telescope
    { '<leader>f',  '<cmd>Telescope find_files<cr>',      desc = 'Find file',                        opts },
    { '<leader>g',  '<cmd>Telescope live_grep<cr>',       desc = 'Live grep',                        opts },
    { '<leader>h',  '<cmd>Telescope help_tags<cr>',       desc = 'Help tags',                        opts },
    { 'ma',         '<cmd>Telescope vim_bookmarks<cr>',   desc = 'View booksmarks',                  opts },

    -- Oil
    { '-',          '<cmd>lua require("oil").open()<cr>', desc = 'Open Oil File Explorer',           opts },

})

-- Harpoon
wk.add({
    { '<leader>a', function() hp:list():add() end,                    desc = 'Append file to harpoon',      opts },
    { '<leader>u', function() hp.ui:toggle_quick_menu(hp:list()) end, desc = 'List files in harpoon',       opts },
    { '<leader>1', function() hp:list():select(1) end,                desc = 'Switch to file 1 in harpoon', opts },
    { '<leader>2', function() hp:list():select(2) end,                desc = 'Switch to file 2 in harpoon', opts },
    { '<leader>3', function() hp:list():select(3) end,                desc = 'Switch to file 3 in harpoon', opts },
    { '<leader>4', function() hp:list():select(4) end,                desc = 'Switch to file 4 in harpoon', opts },
    { '<leader>5', function() hp:list():select(5) end,                desc = 'Switch to file 5 in harpoon', opts },
    { '<leader>6', function() hp:list():select(6) end,                desc = 'Switch to file 6 in harpoon', opts },
    { '<leader>7', function() hp:list():select(7) end,                desc = 'Switch to file 7 in harpoon', opts },
    { '<leader>8', function() hp:list():select(8) end,                desc = 'Switch to file 8 in harpoon', opts },
    { '<leader>9', function() hp:list():select(9) end,                desc = 'Switch to file 9 in harpoon', opts },
})

-- Long
wk.add({
    { '<leader>s',         ':%s/\\<<c-r><c-w>\\>/<c-r><c-w>/gI<left><left><left>',                       desc = 'Replace',      opts },
    { '<leader><leader>e', '<cmd>e ~/.config/nvim/lua/choco/plugins.lua<cr><cmd>cd ~/.config/nvim/<cr>', desc = 'Edit configs', opts },
})
