vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("mdcurran_lsp_attach", {clear = true}),
    callback = function(event)
        local opts = {buffer = event.buf, remap = false}

        -- Jump to the definition of a symbol.
        vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
        -- Opens a quickfix window with all references of a symbol.
        vim.keymap.set("n", "gr", function() vim.lsp.buf.references() end, opts)
    end,
})

vim.diagnostic.config {
    -- Show the message for a diagnostic at the end of the line it applies to.
    -- Neovim only marks the line with a sign and an underline otherwise.
    virtual_text = true,
    float = {border = "rounded"},
}

vim.lsp.config("*", {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

require("mason").setup{}
require("mason-lspconfig").setup {
    ensure_installed = {
        "clangd",
        "gopls",
        "lua_ls",
        "marksman",
        "ols",
        "pylsp",
        "rust_analyzer",
        "zls",
    },
    automatic_enable = true,
}

local cmp = require("cmp")
local cmp_select = {behaviour = cmp.SelectBehavior.Select}

-- Shown beside each suggestion to indicate where it came from. Sources that
-- aren't listed here are labelled with their own name.
local cmp_source_labels = {
    nvim_lsp = "[LSP]",
    nvim_lua = "[nvim]",
}

cmp.setup {
    sources = {
        {name = "path"},
        {name = "nvim_lsp"},
        {name = "nvim_lua"},
        {name = "luasnip", keyword_length = 2},
        {name = "buffer", keyword_length = 3},
    },
    formatting = {
        fields = {"abbr", "menu", "kind"},
        -- Mark suggestions that expand into a snippet with a trailing ~.
        expandable_indicator = true,
        format = function(entry, item)
            local source = entry.source.name
            item.menu = cmp_source_labels[source] or string.format("[%s]", source)
            return item
        end,
    },
    mapping = cmp.mapping.preset.insert {
        ["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
        ["<C-n>"] = cmp.mapping.select_next_item(cmp_select),
        ["<cr>"] = cmp.mapping.confirm({ select = true }),
        ["<C-Space>"] = cmp.mapping.complete(),
    },
}

require("lsp_signature").setup {
    hint_enable = false,
}
