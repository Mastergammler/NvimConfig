return {
    {
        "mbbill/undotree",
        lazy = false
    },
    {
        "folke/todo-comments.nvim",
        lazy = false,
        opts = { signs = false }
    },
    {
        'nvim-telescope/telescope.nvim',
        lazy = false,
        priority = 800,
    },
    {
        'nvim-lua/plenary.nvim',
        lazy = true
    },
    {
        'stevearc/oil.nvim',
        lazy = true
    },
    {
        'NicholasMata/nvim-dap-cs',
        lazy = true
    },
    {
        'nvim-lualine/lualine.nvim',
        lazy = true,
        dependencies = { 'nvim-tree/nvim-web-devicons' }
    },
    {
        'Glench/vim-jinja2-syntax',
        lazy = true
    },
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-neotest/nvim-nio",
            "rcarriga/nvim-dap-ui",
            "theHamsta/nvim-dap-virtual-text",
        },
        lazy = true,
        config = function()
        end
    },
    {
        "ej-shafran/compile-mode.nvim",
        version = "^5.0.0",
        -- you can just use the latest version:
        -- branch = "latest",
        dependencies = {
            "nvim-lua/plenary.nvim",
            -- if you want to enable coloring of ANSI escape codes in
            -- compilation output, add:
            { "m00qek/baleia.nvim", tag = "v1.3.0" },
        },
        config = function()
            local COMPILE_WIN_NAME = "<< compilation >>"
            vim.g.compile_mode = {
                -- if you use something like `nvim-cmp` or `blink.cmp` for completion,
                -- set this to fix tab completion in command mode:
                input_word_completion = true,
                buffer_name = COMPILE_WIN_NAME,
                -- to add ANSI escape code support, add:
                baleia_setup = true,

                -- to make `:Compile` replace special characters (e.g. `%`) in
                -- the command (and behave more like `:!`), add:
                bang_expansion = true,
                use_circular_error_navigation = true,

                default_command = {
                    rust = "cargo build",
                    cpp = "make build",
                    c = "make build"
                },
                error_regexp_table = {
                    rustc = {
                        regex = [[^\s*-->\s*\([^:]\+\):\(\d\+\):\(\d\+\)]],
                        filename = 1,
                        row = 2,
                        col = 3,
                    },
                }
            }
        end
    },
    {
        "m4xshen/hardtime.nvim",
        lazy = false,
        dependencies = { "MunifTanjim/nui.nvim" },
        opts = {
            restricted_keys = {
                ["k"] = false,
                ["j"] = false,
            }

        }
    },
    {
        "stevearc/dressing.nvim",
        opts = {}
    },
    {
        "3rd/image.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        config = function()
            require("image").setup({
                backend = "kitty",
                processor = "magick_cli",

                integrations = {
                    markdown = {
                        enabled = true,
                        clear_in_insert_mode = false,
                        download_remote_images = false
                    }
                }
            })
        end,
    },
    {
        "HiPhish/jinja.vim",
    },
    {
        "SCJangra/table-nvim",
        ft = 'markdown',
        opts = {}
    }
}
