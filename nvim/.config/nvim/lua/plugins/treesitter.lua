return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
      -- Initialize Treesitter with its default settings.
      require("nvim-treesitter").setup()

      -- Parsers for languages used in the configuration.
      require("nvim-treesitter").install({
        -- Shell
        "bash",

        -- C / C++
        "c",
        "cpp",

        -- Java
        "java",

        -- JavaScript / JSX
        "javascript",
        "jsdoc",
        "jsx",

        -- Lua
        "lua",
        "luadoc",

        -- Python
        "python",

        -- Web and configuration
        "css",
        "html",
        "json",
        "markdown",
        "markdown_inline",
        "toml",
        "yaml",

        -- Other
        "diff",
        "gitcommit",
        "gitignore",
        "query",
        "vim",
        "vimdoc",
        })
      -- Enable Treesitter highlighting for supported filetypes.
      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "bash",
          "c",
          "cpp",
          "java",
          "javascript",
          "javascriptreact",
          "css",
          "html",
          "json",
          "lua",
          "markdown",
          "python",
          "query",
          "toml",
          "vim",
          "yaml",
        },
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end,
  },
}
