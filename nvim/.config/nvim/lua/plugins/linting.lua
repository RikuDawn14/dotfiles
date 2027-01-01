return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufWritePost", "InsertLeave" },

    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        bash = { "shellcheck" },
        sh = { "shellcheck" },
        python = { "pylint" },
        javascript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescript = { "eslint_d" },
        typescriptreact = { "eslint_d" },
        yaml = { "yamllint" },
      }

      -- Automatically lint buffers on relevant events
      local lint_group = vim.api.nvim_create_augroup("Linting", {
        clear = true,
      })

      vim.api.nvim_create_autocmd({
        "BufReadPost",
        "BufWritePost",
        "InsertLeave",
      }, {
        callback = function()
          lint.try_lint()
        end,
      })

      lint.try_lint()
    end,
  },
}
