local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- Telescope is a fuzzy finder for traversing files in a directory or
    -- Git repository. ripgrep is a dependency.
    {
        "nvim-telescope/telescope.nvim",
        version = "*",
        dependencies = { "nvim-lua/plenary.nvim" },
    },

    -- Treesitter is a parsing library that builds concrete syntax trees for
    -- source files. This is used in conjunction with other plugins to provide
    -- syntax highlighting, syntax error detection, and a bunch of other stuff
    -- to make the vim experience easier.
    --
    -- Neovim does the parsing and highlighting itself. This plugin installs
    -- the parser for each language, along with the rules (queries) for how to
    -- highlight it. Building a parser requires the tree-sitter-cli package.
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
    },

    -- Colour scheme/theme.
    {
        "Mofiqul/dracula.nvim",
        config = function()
            vim.cmd("colorscheme dracula")
        end,
    },

    -- Additional LSP support not offered by the native Neovim LSP.
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },
    },

    -- Prevents incorrect diagnostics when editing Neovim configuration
    -- files.
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {},
    },

    -- Autocomplete.
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-nvim-lua",
            "saadparwaiz1/cmp_luasnip",
            "L3MON4D3/LuaSnip",
            "rafamadriz/friendly-snippets",
        },
    },

    -- Show line indentations.
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
    },

    -- Git decorations. Shows which lines in a file have been modified, added
    -- or deleted.
    {
        "lewis6991/gitsigns.nvim",
    },

    -- Automatic completion of character pairs (brackets, parentheses, etc).
    -- Also allows for correct indentation of tabs on carriage return.
    {
        "windwp/nvim-autopairs",
        opts = {},
    },

    -- Hovering LSP signature information. Useful when typing to have the
    -- arguments in sight.
    {
        "ray-x/lsp_signature.nvim",
        event = "VeryLazy",
    },

    -- Render Markdown documents in a browser.
    {
        "iamcco/markdown-preview.nvim",
        cmd = {
            "MarkdownPreviewToggle",
            "MarkdownPreview",
            "MarkdownPreviewStop"
        },
        ft = { "markdown" },
        build = function() vim.fn["mkdp#util#install"]() end,
    },

    -- Inline git blame information.
    {
        "f-person/git-blame.nvim"
    },

    {
        "numToStr/Comment.nvim",
        lazy = false,
    },
})
