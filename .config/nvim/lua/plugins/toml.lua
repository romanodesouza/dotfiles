return {
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		opts = function(_, opts)
			vim.list_extend(opts.ensure_installed, { "tombi" })
		end,
	},
	{
		"neovim/nvim-lspconfig",
		opts = { servers = { tombi = {} } },
	},
	{
		"stevearc/conform.nvim",
		opts = { formatters_by_ft = { toml = { "tombi" } } },
	},
	{
		"mfussenegger/nvim-lint",
		opts = { linters_by_ft = { toml = { "tombi" } } },
	},
}
