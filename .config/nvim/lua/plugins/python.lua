return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "pyright", "ruff" })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = { servers = { pyright = {} } },
  },
  {
    "stevearc/conform.nvim",
    opts = { formatters_by_ft = { python = { "ruff_format" } } },
  },
  {
    "mfussenegger/nvim-lint",
    opts = { linters_by_ft = { python = { "ruff" } } },
  },
}
