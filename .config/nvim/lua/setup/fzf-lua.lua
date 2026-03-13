local fzf = require("fzf-lua")

fzf.setup({
	winopts = {
		height = 0.85,
		width = 0.80,
		preview = {
			default = "bat",
			border = "border",
			wrap = "nowrap",
			hidden = "nohidden",
			vertical = "down:45%",
			horizontal = "right:50%",
			layout = "flex",
			flip_columns = 120,
		},
	},
})

