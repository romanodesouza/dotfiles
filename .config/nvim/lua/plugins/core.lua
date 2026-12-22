return {
	-- Color theme
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("catppuccin")
		end,
	},

	-- Automatically clears search highlight when cursor is moved
	{ "junegunn/vim-slash" },

	-- Comment stuff out
	{
		"tpope/vim-commentary",
		config = function()
			vim.keymap.set("", "<leader>c", "<Plug>Commentary", { silent = true })
		end,
	},

	-- Fzf lua
	{
		"ibhagwan/fzf-lua",
		config = function()
			local fzf_lua = require("fzf-lua")

			fzf_lua.setup({
				"fzf-native",
				winopts = {
					preview = { default = false },
				},
				files = {
					cmd = os.getenv("FZF_DEFAULT_COMMAND"),
					actions = {
						["ctrl-g"] = false,
					},
				},
				grep = {
					cmd = "rg --vimgrep --smart-case --line-number --column",
					actions = {
						["ctrl-g"] = false,
					},
				},
			})

			vim.keymap.set({ "n" }, "<C-p>", "<Cmd>FzfLua files header = false<CR>", { silent = true })
			vim.keymap.set({ "n" }, "<leader>b", "<Cmd>FzfLua buffers<CR>", { silent = true })
			vim.keymap.set({ "x" }, "<leader>g", "<Cmd>FzfLua grep_visual<CR>", { silent = true })
			vim.keymap.set({ "n" }, "<leader>g", "<Cmd>FzfLua grep<CR>", { silent = true })
		end,
	},

	{ "williamboman/mason.nvim", opts = {} },

	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {},
			run_on_start = true,
			auto_update = false,
		},
	},

	{
		"saghen/blink.cmp",
		version = "1.*",
		event = "InsertEnter",
		opts = {
			keymap = {
				preset = "default",
				["<CR>"] = { "accept", "fallback" },
			},
			sources = {
				default = { "lsp" },
				providers = {
					lsp = {
						transform_items = function(_, items)
							local Snippet = require("blink.cmp.types").CompletionItemKind.Snippet
							return vim.tbl_filter(function(item)
								return item.kind ~= Snippet
							end, items)
						end,
					},
				},
			},
			completion = {
				trigger = {
					show_on_keyword = true,
					show_on_trigger_character = true,
					show_on_blocked_trigger_characters = { " ", "\n", "\t", '"', "'" },
				},
				menu = {
					auto_show = true,
				},
			},
			signature = {
				enabled = true,
				window = {
					show_documentation = false,
				},
			},
		},
	},

	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"saghen/blink.cmp",
		},
		opts = { servers = {} },
		config = function(_, opts)
			require("mason-lspconfig").setup({ automatic_installation = false })
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			for name, cfg in pairs(opts.servers or {}) do
				cfg.capabilities = capabilities
				if vim.lsp.config then
					vim.lsp.config(name, cfg)
					vim.lsp.enable(name)
				else
					require("lspconfig")[name].setup(cfg)
				end
			end

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local map_opts = { buffer = args.buf }
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, map_opts)
					vim.keymap.set("n", "K", vim.lsp.buf.hover, map_opts)
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, map_opts)
					vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, map_opts)
				end,
			})
		end,
	},

	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		opts = {
			format_on_save = function(bufnr)
				if vim.bo[bufnr].fixeol and not vim.bo[bufnr].binary and not vim.bo[bufnr].eol then
					vim.bo[bufnr].eol = true
				end
				return { timeout_ms = 1500, lsp_format = "fallback" }
			end,
			formatters_by_ft = {},
		},
	},

	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPost", "BufWritePost" },
		opts = { linters_by_ft = {} },
		config = function(_, opts)
			local lint = require("lint")
			lint.linters_by_ft = opts.linters_by_ft or {}
			vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost" }, {
				callback = function()
					lint.try_lint()
				end,
			})
		end,
	},
}
