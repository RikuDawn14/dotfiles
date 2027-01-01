return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "norg", "rmd", "org" },

    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-mini/mini.icons",
    },

    opts = {
      render_modes = { "n", "c", "t" },

      heading = {
        enabled = true,
      },

      code = {
        enabled = true,
        style = "full",
      },

      checkbox = {
        enabled = true,
      },

      bullet = {
        enabled = true,
      },
    },
  },
}
