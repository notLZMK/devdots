-- QOL
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

--- keep cursor centered when scrolling/searching
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Oil
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- fzf-lua
vim.keymap.set("n", "<leader>sh", "<cmd>FzfLua helptags<cr>", { desc = "[S]earch [H]elp" })
vim.keymap.set("n", "<leader>sk", "<cmd>FzfLua keymaps<cr>", { desc = "[S]earch [K]eymaps" })
vim.keymap.set("n", "<leader>sf", "<cmd>FzfLua files<cr>", { desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>ss", "<cmd>FzfLua builtin<cr>", { desc = "[S]earch [S]elect fzf-lua" })
vim.keymap.set("n", "<leader>sw", "<cmd>FzfLua grep_cword<cr>", { desc = "[S]earch current [W]ord" })
vim.keymap.set("n", "<leader>sg", "<cmd>FzfLua live_grep<cr>", { desc = "[S]earch by [G]rep" })
vim.keymap.set("n", "<leader>sd", "<cmd>FzfLua diagnostics_document<cr>", { desc = "[S]earch [D]iagnostics" })
vim.keymap.set("n", "<leader>sr", "<cmd>FzfLua resume<cr>", { desc = "[S]earch [R]esume" })
vim.keymap.set("n", "<leader>s.", "<cmd>FzfLua oldfiles<cr>", { desc = '[S]earch Recent Files ("." for repeat)' })
vim.keymap.set("n", "<leader><leader>", "<cmd>FzfLua buffers<cr>", { desc = "[ ] Find existing buffers" })
vim.keymap.set("n", "<leader>/", "<cmd>FzfLua blines<cr>", { desc = "[/] Fuzzily search in current buffer" })

vim.keymap.set("n", "<leader>s/", function()
	require("fzf-lua").live_grep_glob({
		prompt = "Live Grep in Open Files> ",
		grep_open_files = true,
	})
end, { desc = "[S]earch [/] in Open Files" })

vim.keymap.set("n", "<leader>sc", function()
	require("fzf-lua").files({ cwd = vim.fn.stdpath("config") })
end, { desc = "[S]earch [C]onfig files" })

vim.keymap.set("n", "<leader>sn", function()
	require("fzf-lua").files({ cwd = vim.fn.expand("~/notes/") })
end, { desc = "[S]earch [N]otes" })
