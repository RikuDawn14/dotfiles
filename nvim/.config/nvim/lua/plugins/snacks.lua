return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,

    opts = {
      -- Indentation guides and scope highlighting.
      indent = {
        enabled = true,
        only_scope = false,
        only_current = false,

        animate = {
          enabled = false,
        },
      },

      -- LazyGit floating window integration.
      lazygit = {
        enabled = true,
        win = {
          style = "lazygit",
        },
      },
    },
  },
}
