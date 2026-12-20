return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "marksman", "prettierd", "markdownlint-cli2" })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = { servers = { marksman = {} } },
  },
  {
    "stevearc/conform.nvim",
    opts = { formatters_by_ft = { markdown = { "prettierd" } } },
  },
  {
    "mfussenegger/nvim-lint",
    opts = { linters_by_ft = { markdown = { "markdownlint-cli2" } } },
  },
}
