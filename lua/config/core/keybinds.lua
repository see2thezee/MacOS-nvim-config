local m = vim.keymap -- for conciseness

local function mksilent(opts, ...)
    local m = {..., silent = true, desc = opts}
    return m
end

m.set("n", "<leader>nl", ":nohl<CR>", mksilent("Clear highlights"))

-- increment/decrement numbers
m.set("n", "<leader>+", "<C-a>", mksilent("Increment number")) -- increment
m.set("n", "<leader>-", "<C-x>", mksilent("Decrement number")) -- decrement

-- window management
m.set("n", "<leader>sv", "<C-w>v", mksilent("Split window vertically")) -- split window vertically
m.set("n", "<leader>sh", "<C-w>s", mksilent("Split window horizontally")) -- split window horizontally
m.set("n", "<leader>se", "<C-w>=", mksilent("Make splits equal size")) -- make split windows equal width & height
m.set("n", "<leader>sx", "<cmd>close<CR>", mksilent("Close current split")) -- close current split window

-- subject to change
m.set("n", "<leader>to", "<cmd>tabnew<CR>", mksilent("Open new tab")) -- open new tab
m.set("n", "<leader>tt", "<cmd>tabnew %<CR>", mksilent("Open new tab containing current buffer"))
m.set("n", "<leader>tx", "<cmd>tabclose<CR>", mksilent("Close current tab")) -- close current tab
m.set("n", "<TAB>", "<cmd>tabn<CR>", mksilent("Go to next tab")) --  go to next tab
m.set("n", "<S-TAB>", "<cmd>tabp<CR>", mksilent("Go to previous tab")) --  go to previous tab
m.set("n", "<leader>tf", "<cmd>tabnew %<CR>", mksilent("Open current buffer in new tab")) --  move current buffer to new tab


m.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", mksilent("Toggle Nvimtree"))

m.set("n", "<C-c>", "<cmd>#<CR>", mksilent("Toggle most recent file"))

m.set("n", "Y", "y$", mksilent("Yank to EOL"))
m.set({ "v", "n"}, "L", "$")
m.set({ "v", "n"}, "H", "^")

m.set("v", ">", ">gv", { silent = true })
m.set("v", "<", "<gv", { silent = true })

m.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", mksilent("Telescope find files"))
m.set("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", mksilent("Telescope live grep"))
