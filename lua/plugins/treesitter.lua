return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    config = function()
        local configs = require("nvim-treesitter.configs")
        configs.setup({
            ensure_installed = {
                "c", 
                "lua", 
                "vim", 
                "vimdoc", 
                "query", 
                "markdown", 
                "markdown_inline",
                "bash", 
            },
            auto_install = false,
            highlight = {
                enable = true,
                additional_vim_regex_highlighting = true,
            },
            indent = { enable = true }
        })
    end
   }
