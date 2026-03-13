local modules = {
	ai = { n_lines = 500 },
	surround = {},
	statusline = { use_icons = vim.g.have_nerd_font },
	clue = {},
	-- animate = {},
	-- pairs = {},
	-- comment = {},
	-- indentscope = {},
	-- files = {},
}

-- Setup all enabled modules
for module, opts in pairs(modules) do
	require("mini." .. module).setup(opts)
end

-- Custom statusline sections
MiniStatusline.section_lsp = function()
	local clients = vim.lsp.get_clients({ bufnr = 0 })
	if #clients == 0 then
		return ""
	end

	local names = {}
	for _, client in ipairs(clients) do
		table.insert(names, client.name)
	end
	return "LSP:" .. table.concat(names, ",")
end

MiniStatusline.section_location = function()
	return "%2l:%-2v"
end

-- Mini Clue
local miniclue = require("mini.clue")
miniclue.setup({
	triggers = {
		-- Leader triggers
		{ mode = "n", keys = "<Leader>" },
		{ mode = "x", keys = "<Leader>" },

		-- Built-in completion
		{ mode = "i", keys = "<C-x>" },

		-- `g` key
		{ mode = "n", keys = "g" },
		{ mode = "x", keys = "g" },

		-- Marks
		{ mode = "n", keys = "'" },
		{ mode = "n", keys = "`" },
		{ mode = "x", keys = "'" },
		{ mode = "x", keys = "`" },

		-- Registers
		{ mode = "n", keys = '"' },
		{ mode = "x", keys = '"' },
		{ mode = "i", keys = "<C-r>" },
		{ mode = "c", keys = "<C-r>" },

		-- Window commands
		{ mode = "n", keys = "<C-w>" },

		-- `z` key
		{ mode = "n", keys = "z" },
		{ mode = "x", keys = "z" },

		-- Bracket keys
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },
	},

	clues = {
		-- Leader key groups
		{ mode = "n", keys = "<Leader>f", desc = "+find" },
		{ mode = "n", keys = "<Leader>s", desc = "+search" },
		{ mode = "n", keys = "<Leader>t", desc = "+toggle" },
		{ mode = "n", keys = "<Leader>g", desc = "+git" },
		{ mode = "n", keys = "<Leader>l", desc = "+lsp" },
		{ mode = "n", keys = "<Leader>d", desc = "+debug" },
		{ mode = "n", keys = "<Leader>c", desc = "+code" },
		{ mode = "n", keys = "<Leader>b", desc = "+buffer" },
		{ mode = "n", keys = "<Leader>w", desc = "+window" },
		{ mode = "n", keys = "<Leader>q", desc = "+quit" },

		-- LSP goto group
		{ mode = "n", keys = "gr", desc = "+goto/references" },

		-- Built-in clue generators
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.marks(),
		miniclue.gen_clues.registers(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.z(),
	},

	window = {
		delay = 500, -- Show clues after 500ms
		config = {
			width = "auto",
			border = "rounded",
		},
	},
})

