local wk = require("which-key")

local on_attach = function(_, buffer)
    local opts = { buffer = buffer, noremap = false }
    wk.add({
        { "<leader>k",  "<cmd>Lspsaga hover_doc<cr>",                desc = "Hover",               opts },
        { "gd",         "<cmd>Lspsaga peek_definition<cr>",          desc = "Peek definition",     opts },
        { "gD",         "<cmd>Lspsaga goto_definition<cr>",          desc = "Go to definition",    opts },
        { "gr",         "<cmd>Lspsaga finder ref<cr>",               desc = "References",          opts },
        { "gi",         "<cmd>Lspsaga finder imp<cr>",               desc = "Implementations",     opts },
        { "gs",         "<cmd>Navbuddy<cr>",                         desc = "Symbol list",         opts },
        { "[d",         "<cmd>Lspsaga diagnostic_jump_next<cr>",     desc = "Next diagnostic",     opts },
        { "]d",         "<cmd>Lspsaga diagnostic_jump_prev<cr>",     desc = "Previous diagnostic", opts },
        { "<leader>ra", "<cmd>Lspsaga code_action<cr>",              desc = "Code action",         opts },
        { "<leader>rn", "<cmd>Lspsaga rename<cr>",                   desc = "Rename",              opts },
        { "<leader>b",  "<cmd>lua vim.lsp.buf.format()<cr>",         desc = "Format",              opts },
        { "<leader>x",  "<cmd>Lspsaga show_buf_diagnostics<cr>",     desc = "Show diagnostics",    opts },
        { "<c-s-j>",    "<cmd>lua vim.lsp.buf.signature_help()<cr>", desc = "Signature",           opts },
    })

    vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = buffer,
        callback = function()
            vim.lsp.buf.format()
        end
    })
end


vim.lsp.config('*', {
    capabilities = require('cmp_nvim_lsp').default_capabilities(),
    on_attach = on_attach
})

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            completion = { callSnippet = "Replace" },
            runtime = { version = "LuaJIT" },
            diagnostics = {
                globals = { "vim", "require" },
            },
            format = {
                enable = true,
                defaultConfig = {
                    indent_style = "space",
                    indent_size = 4,
                    tab_width = 4,
                    quote_style = "double",
                    trailing_table_separator = "smart",
                    space_after_comment_dash = true,
                    align_call_args = false,
                    align_function_params = false,
                    align_continuous_assign_statement = false,
                    align_continuous_rect_table_field = false,
                    align_array_table = false
                }
            }
        },
    },
})

vim.lsp.config("clangd", {
    capabilities = vim.tbl_extend("force", require("cmp_nvim_lsp").default_capabilities(), {
        offsetEncoding = "utf-16",
    }),
    on_attach = on_attach,
    root_markers = { "Makefile" },
    cmd = { "clangd", "--enable-config", "--background-index", "--clang-tidy" },
    init_options = {
        usePlaceholders = true,
        completeUnimported = true,
        clangdFileStatus = true,
    },
})

require("lspsaga").setup({
    symbol_in_winbar = {
        enable = false,
    },
    lightbulb = {
        sign = false,
    },
    scroll_preview = {
        scroll_up = "<C-u>",
        scroll_down = "<C-d>",
    },
})
