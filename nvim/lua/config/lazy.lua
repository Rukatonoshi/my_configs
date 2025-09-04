-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({"git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath})
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo(
            {
                {"Failed to clone lazy.nvim:\n", "ErrorMsg"},
                {out, "WarningMsg"},
                {"\nPress any key to exit..."}
            },
            true,
            {}
        )
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
require("lazy").setup(
    {
        spec = {
            -- CHADtree
            {
                "ms-jpq/chadtree",
                branch = "chad",
                config = function()
                    vim.keymap.set("n", "<c-n>", "<cmd>CHADopen<CR>")
                    local chadtree_settings = {
                        keymap = {
                            tertiary = {"<tab>"}
                        },
                        xdg = false,
                        view = {
                            width = 60
                        },
                        ignore = {
                            name_exact = {"node_modules"}
                        }
                    }
                    vim.api.nvim_set_var("chadtree_settings", chadtree_settings)
                end
            },
            -- theme
            {
                "rebelot/kanagawa.nvim"
            },
            {
                'everviolet/nvim', name = 'evergarden',
                priority = 1000, -- Colorscheme plugin is loaded first before any other plugins
                opts = {
                    theme = {
                        variant = 'winter', -- 'winter'|'fall'|'spring'|'summer'
                        accent = 'purple',
                    },
                    editor = {
                        transparent_background = false,
                        override_terminal = true,
                        sign = { color = 'yellow' },
                        float = {
                            color = 'mantle',
                            solid_border = false,
                        },
                        completion = {
                            color = 'surface0',
                        },
                    },
                        style = {
                            tabline = { 'reverse' },
                            search = { 'italic', 'reverse' },
                            incsearch = { 'italic', 'reverse' },
                            types = { 'italic' },
                            keyword = { 'italic' },
                            comment = { 'italic' },
                        },
                        overrides = {},
                        color_overrides = {},
                },
                integrations = {
                    indent_blankline = { enable = true, scope_color = 'green' },
                },
            },
            {
                "lukas-reineke/indent-blankline.nvim",
                main = "ibl",
                ---@module "ibl"
                ---@type ibl.config
                opts = {},
                config = function()
                    local highlight = {
                        "RainbowRed",
                        "RainbowYellow",
                        "RainbowBlue",
                        "RainbowOrange",
                        "RainbowGreen",
                        "RainbowViolet",
                        "RainbowCyan",
                    }
                    local hooks = require "ibl.hooks"
                    -- create the highlight groups in the highlight setup hook, so they are reset
                    -- every time the colorscheme changes
                    hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
                        vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" })
                        vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
                        vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" })
                        vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
                        vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#98C379" })
                        vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
                        vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" })
                    end)
                        require("ibl").setup {
                            indent = {
                                highlight = highlight,
                                char = { '▏', '╎', '╏', '┆', '┇', '┊', '┋' },
                                smart_indent_cap = true,
                            },
                            whitespace = {
                                remove_blankline_trail = false,
                            },
                            scope = {
                                highlight = highlight,
                                enabled = true,
                            },
                        }
                        hooks.register(hooks.type.SCOPE_HIGHLIGHT, hooks.builtin.scope_highlight_from_extmark)
                end,
            },
            {
                "nvim-treesitter/nvim-treesitter",
                lazy = false,
                build = ":TSUpdate",
	            config = function()
                    local configs = require("nvim-treesitter.configs")
                    configs.setup({
                        ensure_installed = { "lua", "perl", "python" },
                        highlight = {
                            enable = true,
                            -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
                            -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
                            -- Using this option may slow down your editor, and you may see some duplicate highlights.
                            -- Instead of true it can also be a list of languages
                            additional_vim_regex_highlighting = false,
                        },
                    })
                end,
            }
        },
        -- Configure any other settings here. See the documentation for more details.
        -- colorscheme that will be used when installing plugins.
        install = {colorscheme = {"habamax"}},
        -- automatically check for plugin updates
        checker = {enabled = true}
    }
)
