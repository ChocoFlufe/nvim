local telescope = require("telescope")
local actions = require("telescope.actions")
local vimgrep_arguments = { unpack(require('telescope.config').values.vimgrep_arguments) }

table.insert(vimgrep_arguments, "--hidden")
table.insert(vimgrep_arguments, "--glob")

table.insert(vimgrep_arguments, "!**/.git/*")

telescope.setup {
    defaults = {
        vimgrep_arguments = vimgrep_arguments,
        file_ignore_patterns = {
            '%.o',
            '%.bin',
            '%.cache',
            '%.out',
            '%.class',
            '%.pdf',
            '%.mkv',
            '%.mp4',
            '%.zip',
        },
        layout_strategy = 'minimal',

        layout_config = {
            minimal = {
                prompt_position = 'top',
                prompt_min_width = 20,
                prompt_max_width = 100,
                preview_width = 100,
                results_border = true,
            }
        },

        path_display = { 'smart' },
        mappings = {
            i = {
                ["<c-j>"] = actions.preview_scrolling_up,
                ["<c-k>"] = actions.preview_scrolling_down,
                ["<c-p>"] = require('telescope.actions.layout').toggle_preview,
                ["<esc>"] = actions.close,
            }
        },
        -- borderchars = {
        --     prompt = { "─", " ", " ", " ", "─", "─", " ", " " },
        --     -- results = { "|" },
        --     -- preview = { "|" },
        -- },
    },
    pickers = {
        find_files = {
            find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
        },
    },
    layout_config = {
        horizontal = {
            preview_cutoff = 100,
            preview_width = 0.6
        }
    },
    extensions = {
        ['ui-select'] = {
            require('telescope.themes').get_dropdown()
        }
    }
}

telescope.load_extension("ui-select")
telescope.load_extension("vim_bookmarks")
telescope.load_extension('minimal_layout')

require('nvim-treesitter.configs')
    .setup({
        ensure_installed = { 'vim', 'vimdoc', 'lua', 'javascript', 'c',
            'typescript', 'rust', 'tsx', 'json', 'markdown',
            'markdown_inline', 'cpp' },
        sync_install = false,
        auto_install = true,
        ignore_install = { 'javascript' },
        highlight =
        {
            enable = true,
            disable = {},
            additional_vim_regex_highlighting = false,
        },
        indent = { enable = true, disable = {} },
        autotag = { enable = true },
        endwise =
        {
            enable = true,
        },
    })

require("auto-session").setup({
    suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
    session_lens = {
        picker = telescope,
        mappings = {
            delete_session = { "i", "<C-d>" },
            alternate_session = { "i", "<C-s>" },
            copy_session = { "i", "<C-y>" },
        },
    },
    load_on_setup = true,
})

require('oil').setup({
    default_file_explorer = false,
    view_options = {
        show_hidden = true,
    },
    keymaps = {
        ["'"] = "actions.select",
    }
})
