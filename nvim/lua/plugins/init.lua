return {
    { 'williamboman/mason.nvim', opts = {} },
    { 'neovim/nvim-lspconfig' },
    { "j-hui/fidget.nvim",       opts = {} },
    {
        'nvim-treesitter/nvim-treesitter',
        version = false,
        build = ':TSUpdate',
    },
    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.8',
        dependencies = {
            'nvim-lua/plenary.nvim',
            "nvim-lua/popup.nvim",
            {
                'nvim-telescope/telescope-fzf-native.nvim',
                run = 'make',
                cond = vim.fn.executable "make" == 1
            }
        },
        opts = {
            pickers = {
                find_files = {
                    theme = "ivy",
                },
                live_grep = {
                    theme = "ivy",
                }
            },
        },
    },
    { 'nvim-mini/mini.starter',       version = '*' },
    { 'nvim-mini/mini.statusline',    version = '*' },
    { "ellisonleao/gruvbox.nvim",     priority = 1000, config = true, opts = ... },
    { "lewis6991/gitsigns.nvim" },
    { "yazeed1s/minimal.nvim" },
    { "yazeed1s/oh-lucy.nvim" },
    { "cryptomilk/nightcity.nvim" },
    { "miikanissi/modus-themes.nvim", priority = 1000 },
    {
        "folke/twilight.nvim",
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        }
    },
    {
        "folke/todo-comments.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        }
    },
    {
        "neovim/nvim-lspconfig", -- REQUIRED: for native Neovim LSP integration
        lazy = false,      -- REQUIRED: tell lazy.nvim to start this plugin at startup
        dependencies = {
            -- main one
            { "ms-jpq/coq_nvim",       branch = "coq" },

            -- 9000+ Snippets
            { "ms-jpq/coq.artifacts",  branch = "artifacts" },

            -- lua & third party sources -- See https://github.com/ms-jpq/coq.thirdparty
            -- Need to **configure separately**
            { 'ms-jpq/coq.thirdparty', branch = "3p" }
            -- - shell repl
            -- - nvim lua api
            -- - scientific calculator
            -- - comment banner
            -- - etc
        },
        init = function()
            vim.g.coq_settings = {
                auto_start = "shut-up",
                limits = {
                    completion_auto_timeout = 0.088,
                    completion_manual_timeout = 0.66,
                },
            }
        end,
        config = function()
            vim.lsp.config('*', require("coq").lsp_ensure_capabilities({}))
        end,
    },
    { 'akinsho/git-conflict.nvim',             version = "*", config = true },
    { "https://github.com/nvim-mini/mini.nvim" },
}
