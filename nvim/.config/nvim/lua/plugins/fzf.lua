return {
  {
    "ibhagwan/fzf-lua",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    cmd = "FzfLua",

    opts = {
      { "default-title" },

      files = {
        prompt = "Files❯ ",
      },

      grep = {
        prompt = "Grep❯ ",
      },

      winopts = {
        height = 0.85,
        width = 0.80,
        preview = {
          layout = "flex",
          horizontal = "right:50%",
          vertical = "down:50%",
        },
      },
    },

    keys = {
      { "<leader>ff", "<cmd>FzfLua files<CR>", desc = "Find Files" },
      { "<leader>fg", "<cmd>FzfLua live_grep<CR>", desc = "Live Grep" },
      { "<leader>fb", "<cmd>FzfLua buffers<CR>", desc = "Find Buffers" },
      { "<leader>fr", "<cmd>FzfLua oldfiles<CR>", desc = "Recent Files" },
      { "<leader>fh", "<cmd>FzfLua helptags<CR>", desc = "Help Tags" },
      { "<leader>fc", "<cmd>FzfLua commands<CR>", desc = "Commands" },
      { "<leader>fs", "<cmd>FzfLua lsp_document_symbols<CR>", desc = "Document Symbols" },
      { "<leader>fS", "<cmd>FzfLua lsp_workspace_symbols<CR>", desc = "Workspace Symbols" },
    },
  },
}
