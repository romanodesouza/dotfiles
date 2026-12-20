return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "yaml-language-server", "yamlfmt", "yamllint" })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        yamlls = { settings = { yaml = { schemaStore = { enable = true } } } },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = { formatters_by_ft = { yaml = { "yamlfmt" } } },
  },
  {
    "mfussenegger/nvim-lint",
    opts = { linters_by_ft = { yaml = { "yamllint" } } },
  },
}

