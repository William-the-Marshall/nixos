vim.api.nvim_create_autocmd("VimEnter", {
    once = true,
    callback = function()
        if vim.fn.isdirectory(vim.fn.expand("%")) == 1 then
            vim.cmd.Ex()
        end
    end,
})
