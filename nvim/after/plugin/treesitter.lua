local treesitter = require("nvim-treesitter")

treesitter.install {
    "go",
    "lua",
    "rust",
    "toml",
}

local available = {}
for _, language in ipairs(treesitter.get_available()) do
    available[language] = true
end

local function can_highlight(language)
    local ok, result = pcall(function()
        return vim.treesitter.language.add(language)
            and vim.treesitter.query.get(language, "highlights") ~= nil
    end)
    return ok and result
end

-- Syntax highlighting has to be switched on for each buffer. Do so for every
-- file type we have a parser for, installing the parser first if need be.
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("mdcurran_treesitter", {clear = true}),
    callback = function(event)
        local language = vim.treesitter.language.get_lang(event.match)
        if not language then
            return
        end

        local function highlight()
            if vim.api.nvim_buf_is_valid(event.buf) and can_highlight(language) then
                vim.treesitter.start(event.buf, language)
            end
        end

        if can_highlight(language) then
            highlight()
        elseif available[language] then
            treesitter.install(language):await(vim.schedule_wrap(highlight))
        end
    end,
})
