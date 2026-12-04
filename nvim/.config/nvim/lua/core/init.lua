local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins", {
    checker = { enabled = true, notify = false },
    change_detection = { notify = false, },
    performance = {
        rtp = {
            disabled_plugins = {
                "netrw",
                "netrwPlugin",
            },
        },
    }
})

local venv = vim.fn.getcwd() .. "/.venv/bin/python"
if vim.fn.filereadable(venv) == 1 then
    vim.g.python3_host_prog = venv
end
