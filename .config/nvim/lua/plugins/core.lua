return {
  -- Color theme
   {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function() vim.cmd.colorscheme("catppuccin") end,
  },

  -- Automatically clears search highlight when cursor is moved
  { "junegunn/vim-slash" },

  -- Comment stuff out
  {
    "tpope/vim-commentary",
    config = function()
      vim.keymap.set("", "<leader>c", "<Plug>Commentary", { silent = true })
    end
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
          actions = {
            ["ctrl-g"] = false,
          },
        },
      })

      vim.keymap.set({ "n" }, "<C-p>", "<Cmd>FzfLua files header = false<CR>", { silent = true })
      vim.keymap.set({ "n" }, "<M-b>", "<Cmd>FzfLua buffers<CR>", { silent = true })
      vim.keymap.set({ "x" }, "<M-s>", "<Cmd>FzfLua grep_visual<CR>", { silent = true })
      vim.keymap.set({ "n" }, "<M-s>", "<Cmd>FzfLua grep<CR>", { silent = true })
    end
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
    "neovim/nvim-lspconfig",
    dependencies = { "williamboman/mason.nvim", "williamboman/mason-lspconfig.nvim" },
    opts = { servers = {} },
    config = function(_, opts)
      require("mason-lspconfig").setup({ automatic_installation = false })
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      local on_attach = function(client, bufnr)
        if client:supports_method("textDocument/completion") then
          vim.lsp.completion.enable(true, client.id, bufnr, { autotrigger = true })
        end
      end

      for name, cfg in pairs(opts.servers or {}) do
        cfg.capabilities = capabilities
        cfg.on_attach = on_attach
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
      format_on_save = { timeout_ms = 1500, lsp_format = "fallback" },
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
        callback = function() lint.try_lint() end,
      })
    end,
  },
}
