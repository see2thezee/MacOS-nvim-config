vim.lsp.config["lua_ls"] = {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = { ".luarc.json", ".git" },
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim", "love" },
            },
        },
    },
}

vim.lsp.enable("lua_ls")
