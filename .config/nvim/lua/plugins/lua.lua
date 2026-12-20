local lint = require("lint")
lint.linters.selene.args = {
	"--display-style",
	"json",
	"--config",
	vim.fn.expand("~/.config/nvim/selene.toml"),
	"-",
}

return {
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		opts = function(_, opts)
			vim.list_extend(opts.ensure_installed, { "lua-language-server", "stylua", "selene" })
		end,
	},
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				lua_ls = { settings = { Lua = { diagnostics = { globals = { "vim" } } } } },
			},
		},
	},
	{
		"stevearc/conform.nvim",
		opts = { formatters_by_ft = { lua = { "stylua" } } },
	},
	{
		"mfussenegger/nvim-lint",
		opts = { linters_by_ft = { lua = { "selene" } } },
	},
}
