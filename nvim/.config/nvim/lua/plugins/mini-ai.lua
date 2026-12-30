return {
  {
    "echasnovski/mini.ai",
    version = "*",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = {
      {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
      },
    },
    config = function()
      local ai = require("mini.ai")

      ai.setup({
        n_lines = 50,
        custom_textobjects = {
          o = require("mini.ai").gen_spec.treesitter({
            a = "@block.outer",
            i = "@block.inner",
          }),

          f = require("mini.ai").gen_spec.treesitter({
            a = "@function.outer",
            i = "@function.inner",
          }),

          c = require("mini.ai").gen_spec.treesitter({
            a = "@class.outer",
            i = "@class.inner",
          }),
        },
      })
    end,
  },
}
