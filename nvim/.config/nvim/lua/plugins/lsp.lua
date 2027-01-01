return {
  -- LSP server configurations
  {
    "neovim/nvim-lspconfig",
  },

  -- LSP and development tool installer
  {
    "mason-org/mason.nvim",
    opts = {
      ui = {
        border = "rounded",
      },
    },
  },

  -- Connect Mason to Neovim's LSP configuration
  {
    "mason-org/mason-lspconfig.nvim",
    lazy = false,
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      -- Automatically install these language servers.
      ensure_installed = {
        "vtsls",
        "basedpyright",
        "bashls",
        "lua_ls",
        "yamlls",
        "jsonls",
        "html",
        "cssls",
        -- "jdtls",
      },

      -- Automatically enable installed language servers.
      automatic_enable = {
        "vtsls",
        "basedpyright",
        "bashls",
        "lua_ls",
        "yamlls",
        "jsonls",
        "html",
        "cssls",
      },
    },
  },
}
