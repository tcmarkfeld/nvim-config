local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
        "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {
        "nvim-telescope/telescope.nvim",
        version = "*",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }, -- loaded in after/plugin/telescope.lua
        },
    },

    {
        "rose-pine/neovim",
        name = "rose-pine",
        opts = {
            disable_background = true,
            styles = { italic = false },
        },
    },

    "EdenEast/nightfox.nvim",

    -- VS Code dark theme (Dark Modern background, Dark+ syntax colors).
    { "Mofiqul/vscode.nvim", opts = {} },

    {
        "neanias/everforest-nvim",
        main = "everforest",
        opts = {},
    },

    {
        "vague2k/vague.nvim",
        opts = {},
    },

    {
        "rebelot/kanagawa.nvim",
        opts = {
            compile = false,  -- enable compiling the colorscheme
            undercurl = true, -- enable undercurls
            commentStyle = { italic = true },
            functionStyle = {},
            keywordStyle = { italic = true },
            statementStyle = { bold = true },
            typeStyle = {},
            transparent = false,   -- do not set background color
            dimInactive = false,   -- dim inactive window `:h hl-NormalNC`
            terminalColors = true, -- define vim.g.terminal_color_{0,17}
            colors = {             -- add/modify theme and palette colors
                palette = {},
                theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
            },
            overrides = function(colors) -- add/modify highlights
                return {}
            end,
            theme = "wave",    -- Load "wave" theme when 'background' option is not set
            background = {     -- map the value of 'background' option to a theme
                dark = "wave", -- try "dragon" !
                light = "lotus"
            },
        },
    },

    -- Keymaps live in after/plugin/trouble.lua.
    {
        "folke/trouble.nvim",
        cmd = "Trouble",
        opts = {},
    },

    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        cmd = "Neotree",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
        opts = {
            filesystem = {
                follow_current_file = { enabled = true }, -- highlight and expand to the open file, like VS Code
                use_libuv_file_watcher = true, -- refresh when files are added/removed outside Neovim
            },
            -- Single click opens a file or toggles a folder, like VS Code.
            window = {
                mappings = {
                    ["<LeftRelease>"] = "open",
                    ["<2-LeftMouse>"] = "none",
                },
            },
        },
    },

    -- Open buffers as tabs along the top, like VS Code. Cycle with [b / ]b.
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                diagnostics = "nvim_lsp",
                -- Switch in place so closing the file window cannot focus Neo-tree on mouse release.
                close_command = function(bufnr)
                    local win = vim.fn.bufwinid(bufnr)
                    if win ~= -1 then
                        local tabs = require("bufferline").get_elements().elements
                        for i, tab in ipairs(tabs) do
                            if tab.id == bufnr then
                                local next_tab = tabs[i - 1] or tabs[i + 1]
                                local target = next_tab and next_tab.id or vim.api.nvim_create_buf(true, false)
                                vim.api.nvim_win_set_buf(win, target)
                                break
                            end
                        end
                    end
                    vim.cmd.bdelete(bufnr)
                end,
                -- Start the tabs after the explorer instead of above it.
                offsets = { { filetype = "neo-tree", text = "Explorer", highlight = "Directory", separator = true } },
                -- Hide directory buffers (e.g. from `nvim .`); only files get tabs.
                custom_filter = function(bufnr)
                    return vim.fn.isdirectory(vim.api.nvim_buf_get_name(bufnr)) == 0
                end,
            },
            -- Keep file names in the normal tab color; only the diagnostic count shows severity.
            highlights = function(defaults)
                local hl = defaults.highlights
                -- Inactive tabs default to the Comment color (green in the vscode theme); use VS Code's gray.
                local gray = { [hl.background.fg] = "#9d9d9d", [hl.diagnostic.fg] = "#6e6e6e", [hl.duplicate.fg] = "#8a8a8a" }
                for _, group in pairs(hl) do
                    group.fg = gray[group.fg] or group.fg
                end
                for _, sev in ipairs({ "error", "warning", "info", "hint" }) do
                    hl[sev].fg = hl.background.fg
                    hl[sev .. "_visible"].fg = hl.buffer_visible.fg
                    hl[sev .. "_selected"].fg = hl.buffer_selected.fg
                end
                return hl
            end,
        },
    },

    { "nvim-treesitter/nvim-treesitter", branch = "main", lazy = false, build = ":TSUpdate" },
    "theprimeagen/harpoon",
    "mbbill/undotree",
    "tpope/vim-fugitive",
    { "lewis6991/gitsigns.nvim", opts = {} }, -- keymaps in after/plugin/gitsigns.lua

    -- LSP + completion, configured in after/plugin/lsp.lua
    "neovim/nvim-lspconfig",
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-buffer",
    { "L3MON4D3/LuaSnip", version = "v2.*" },

    { "markwoodhall/vim-nuget", dependencies = { "mattn/webapi-vim" } },
    "junegunn/fzf.vim",

    -- File picker + live grep with frecency ranking. Keymaps in after/plugin/fff.lua.
    {
        "dmtrKovalenko/fff",
        tag = "v0.12.0", -- pinned; the repo cuts several nightly tags a day
        build = function() require("fff.download").download_or_build_binary() end,
        lazy = false, -- the plugin lazy-initialises itself
        opts = {},
    },
}, {
    rocks = { enabled = false },
})
