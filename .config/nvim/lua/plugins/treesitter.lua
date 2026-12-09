-- plugins/treesitter.lua

local treesitter = require("nvim-treesitter")

treesitter.setup({
    install_dir = vim.fn.stdpath("data") .. "/site",
})

local languages = {
    "lua",
    "python",
    "javascript",
    "typescript",
    "cpp",
    "c",
    "markdown",
    "markdown_inline",
}

treesitter.install(languages):wait(300000)

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup(
        "TreesitterHighlighting",
        { clear = true }
    ),
    pattern = "*",
    callback = function(args)
        local lang = vim.treesitter.language.get_lang(
            vim.bo[args.buf].filetype
        )

        if lang and #vim.api.nvim_get_runtime_file(
            "parser/" .. lang .. ".so", false
        ) > 0 then
            vim.treesitter.start(args.buf, lang)
        end
    end,
})
