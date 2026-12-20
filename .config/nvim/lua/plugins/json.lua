return {
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		opts = function(_, opts)
			vim.list_extend(opts.ensure_installed, { "json-lsp" })
		end,
	},
	{
		"neovim/nvim-lspconfig",
		opts = { servers = { jsonls = {} } },
	},
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				json = { "jq" },
				jsonc = { "jq" },
			},
		},
	},
}
