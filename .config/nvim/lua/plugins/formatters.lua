return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = "", -- all modes
				desc = "[F]ormat buffer",
			},
		},
		opts = {
			notify_on_error = false,
			format_on_save = false,
			formatters_by_ft = {
				lua = { "stylua" },
				-- python = { "ruff" },
				-- javascript = { "prettierd", "prettier", stop_after_first = true },
			},
		},
	},
	{
		"NMAC427/guess-indent.nvim",
		lazy = false,
		config = function()
			require("guess-indent").setup({
			})
		end,
	},
}

