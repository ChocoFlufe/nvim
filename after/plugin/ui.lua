-- local rainbow = require('rainbow-delimiters')
-- local colors = require("gruvbox-baby.colors").config()
-- local hooks = require "ibl.hooks"
--
-- local highlight = {
--     "RainbowRed",
--     "RainbowYellow",
--     "RainbowBlue",
--     "RainbowOrange",
--     "RainbowGreen",
--     "RainbowViolet",
--     "RainbowCyan",
-- }
--
-- vim.g.rainbow_delimiters = {
--     strategy = {
--         [''] = 'rainbow-delimiters.strategy.global',
--         vim = 'rainbow-delimiters.strategy.local',
--     },
--     query = {
--         [''] = 'rainbow-delimiters',
--         lua = 'rainbow-blocks',
--     },
--     priority = {
--         [''] = 110,
--         lua = 210,
--     },
--     highlight = highlight,
-- }
-- hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
--     vim.api.nvim_set_hl(0, "RainbowRed", { fg = colors.red })
--     vim.api.nvim_set_hl(0, "RainbowYellow", { fg = colors.soft_yellow })
--     vim.api.nvim_set_hl(0, "RainbowBlue", { fg = colors.light_blue })
--     vim.api.nvim_set_hl(0, "RainbowOrange", { fg = colors.orange })
--     vim.api.nvim_set_hl(0, "RainbowGreen", { fg = colors.forest_green })
--     vim.api.nvim_set_hl(0, "RainbowViolet", { fg = colors.magenta })
--     vim.api.nvim_set_hl(0, "RainbowCyan", { fg = colors.blue_gray })
-- end)
--
-- require("ibl").setup { scope = { highlight = highlight } }
--
-- hooks.register(hooks.type.SCOPE_HIGHLIGHT, hooks.builtin.scope_highlight_from_extmark)
require("ibl").setup()

require("nvim-navic").setup({
    highlight = true,
    click = true,
    lsp = {
        auto_attach = false,
    }
})

require("nvim-navbuddy").setup({
    window = {
        border = "single",
    },
    lsp = {
        auto_attach = false,
    }
})

require("lualine").setup({
    options = {
        theme = "gruvbox-baby",
    },
    sections = {
        lualine_x = {
            function()
                return require("auto-session.lib").current_session_name(true)
            end,
        },
    },
})

require("noice").setup({
    lsp = {
        override = {
            ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
            ["vim.lsp.util.stylize_markdown"] = true,
            ["cmp.entry.get_documentation"] = true,
        },
    },
    presets = {
        bottom_search = false,
        command_palette = true,
        long_message_to_split = true,
        inc_rename = false,
        lsp_doc_border = true,
    },
    views = {
        cmdline_popup = {
            position = {
                row = 5,
                col = "50%",
            },
            size = {
                width = 60,
                height = "auto",
            },
            -- border = {
            --     style = "none",
            --     padding = { 2, 3 },
            -- },
            -- filter_options = {},
            -- win_options = {
            --     winhighlight = "NormalFloat:NormalFloat,FloatBorder:FloatBorder",
            -- },
        },
        popupmenu = {
            relative = "editor",
            position = {
                row = 8,
                col = "50%",
            },
            size = {
                width = 60,
                height = 10,
            },
            border = {
                style = "rounded",
                padding = { 0, 1 },
            },
            win_options = {
                winhighlight = { Normal = "Normal", FloatBorder = "DiagnosticInfo" },
            },
        },
    },
})

require('fidget').setup({
    -- window = {
    --     -- winblend = 0,
    --     tabstop = 4,
    -- },
})
