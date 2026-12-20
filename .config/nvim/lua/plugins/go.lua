return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "gopls", "goimports", "golangci-lint" })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = { servers = { gopls = {} } },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        go = { "goimports" },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = { linters_by_ft = { go = { "golangcilint" } } },
  },
}

