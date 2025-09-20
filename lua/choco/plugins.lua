-- lazy.nvim bootstrap
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        'git',
        'clone',
        '--filter=blob:none',
        'https://github.com/folke/lazy.nvim.git',
        '--branch=stable', -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
    -- Themes
    'luisiacc/gruvbox-baby',
    -- UI
    {
        "SmiteshP/nvim-navbuddy",
        dependencies = {
            "SmiteshP/nvim-navic",
            "MunifTanjim/nui.nvim"
        },
        opts = { lsp = { auto_attach = true } },
        event = 'LspAttach',
    },
    {
        "folke/todo-comments.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {}
    },
    'nvim-lualine/lualine.nvim',
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        ---@module "ibl"
        ---@type ibl.config
        opts = {},
    },
    -- 'HiPhish/rainbow-delimiters.nvim',
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
            "rcarriga/nvim-notify",
        }
    },
    'j-hui/fidget.nvim',

    -- Lsp
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {},
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
    },
    {
        "glepnir/lspsaga.nvim",
        event = "LspAttach",
        dependencies = {
            { "nvim-tree/nvim-web-devicons" },
            { "nvim-treesitter/nvim-treesitter" },
        },
    },
    'onsails/lspkind.nvim',
    -- Autocompletion
    'hrsh7th/nvim-cmp',
    'hrsh7th/cmp-nvim-lsp',
    'saadparwaiz1/cmp_luasnip',
    'hrsh7th/cmp-nvim-lua',
    'hrsh7th/cmp-path',
    'hrsh7th/cmp-buffer',
    'f3fora/cmp-spell',
    'KadoBOT/cmp-plugins',
    'mtoohey31/cmp-fish',
    'ray-x/cmp-treesitter',
    'hrsh7th/cmp-nvim-lsp-document-symbol',
    'hrsh7th/cmp-nvim-lsp-signature-help',
    'hrsh7th/cmp-calc',
    'hrsh7th/cmp-cmdline',
    'rafamadriz/friendly-snippets',
    {
        "L3MON4D3/LuaSnip",
        dependencies = { "rafamadriz/friendly-snippets" },
    },
    -- Editor
    'folke/which-key.nvim',
    {
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        dependencies = { "nvim-lua/plenary.nvim" }
    },
    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.8',
        dependencies = { 'nvim-lua/plenary.nvim' }
    },
    'josa42/nvim-telescope-minimal-layout',
    'nvim-telescope/telescope-ui-select.nvim',
    'MattesGroeger/vim-bookmarks',
    'tom-anders/telescope-vim-bookmarks.nvim',
    'glts/vim-radical',
    'glts/vim-magnum',
    "rmagatti/auto-session",
    'stevearc/oil.nvim',

    -- Text
    'windwp/nvim-autopairs',
    'rmagatti/alternate-toggler',
    'tpope/vim-surround',
    'gcmt/wildfire.vim',
    'tommcdo/vim-exchange',
    {
        'Julian/vim-textobj-variable-segment',
        dependencies = { 'kana/vim-textobj-user' }
    },
    'numToStr/Comment.nvim',

    -- Navigation
    {
        "abecodes/tabout.nvim",
        event = 'InsertCharPre',
        priority = 1000,
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "L3MON4D3/LuaSnip",
            "hrsh7th/nvim-cmp"
        },
    },
    "ggandor/leap.nvim",
}

local opts = {}

require('lazy').setup(plugins, opts)
