-- Autocmds are automatically loaded on the VeryLazy event
-- with `vim.api.nvim_create_autocmd`

local autocmd = vim.api.nvim_create_autocmd

-- Filetype-specific indentation
autocmd("FileType", {
  pattern = {
    -- Two-space indentation
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "json",
    "css",
    "html",
    "yaml",
    "lua",
  },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.expandtab = true
  end,
})

-- YAML settings
autocmd("FileType", {
  pattern = "yaml",
  callback = function()
    -- Prevent incorrect comment indentation.
    vim.opt_local.indentkeys:remove("0#")
  end,
})

-- Automatically reload files changed outside Neovim.
autocmd({ "FocusGained", "BufEnter" }, {
  pattern = "*",
  command = "checktime",
})

-- Highlight text after yanking.
autocmd("TextYankPost", {
  callback = function()
    vim.hl.hl_op()
  end,
})

-- Restore cursor position when reopening a file.
autocmd("BufReadPost", {
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)

    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Automatically create missing directories when saving files.
autocmd("BufWritePre", {
  callback = function(args)
    local dir = vim.fn.fnamemodify(args.file, ":p:h")

    if vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, "p")
    end
  end,
})
