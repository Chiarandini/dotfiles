vim.api.nvim_create_autocmd("FileType", {
    pattern = "oil",
    callback = function(args)
        vim.keymap.set("n", "/", function()
            require("oil_extras.pick").pick()
        end, {
            buffer = args.buf,
            desc = "fuzzy-find entries in this dir",
        })
    end,
})
