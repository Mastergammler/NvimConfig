local blazor = require("mg.test.blazor")

local highlightGroup = vim.api.nvim_create_augroup("CustomHighlight", { clear = false })

vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "TextChangedP", "TextChangedI" }, {
    pattern = "*.razor",
    group = highlightGroup,
    callback = function()
        vim.defer_fn(function()
            blazor.highlight()
        end, 100)
    end
})

vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "TextChangedI" }, {
    pattern = "*.md",
    callback = function(args)
        require("mg.markdown").highlight_buffer(args.buf)
    end,
})

-- disable markdown, because we use our own highlighter
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "markdown", "markdown.mdx" },
    callback = function(args)
        vim.schedule(function()
            if vim.api.nvim_buf_is_valid(args.buf) then
                vim.treesitter.stop(args.buf)
                vim.bo[args.buf].syntax = ""
            end
        end)
    end,
})
