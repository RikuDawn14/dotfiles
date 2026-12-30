
-- YAML lint command
vim.api.nvim_create_user_command("YamlLint", function()
  if vim.fn.executable("yamllint") == 0 then
    vim.notify("yamllint is not installed", vim.log.levels.ERROR)
    return
  end

  local file = vim.api.nvim_buf_get_name(0)

  if file == "" then
    vim.notify("Current buffer has no file", vim.log.levels.ERROR)
    return
  end

  vim.system({ "yamllint", file }, {
    text = true,
  }, function(result)
    vim.schedule(function()
      local output = result.stdout .. result.stderr

      if result.code == 0 then
        vim.notify("YAML lint passed", vim.log.levels.INFO)
      else
        vim.notify(output, vim.log.levels.WARN, {
          title = "YAML lint",
        })
      end
    end)
  end)
end, {
  desc = "Lint current YAML file",
})

-- Quick sudo write
vim.api.nvim_create_user_command("W", function()
  local file = vim.api.nvim_buf_get_name(0)

  if file == "" then
    vim.notify("Current buffer has no file", vim.log.levels.ERROR)
    return
  end

  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)

  local result = vim.fn.system(
    { "sudo", "tee", file },
    table.concat(lines, "\n") .. "\n"
  )

  if vim.v.shell_error == 0 then
    vim.cmd("edit!")
    vim.notify("File saved with elevated privileges", vim.log.levels.INFO)
  else
    vim.notify(result, vim.log.levels.ERROR, {
      title = "Sudo write failed",
    })
  end
end, {
  desc = "Write file with sudo",
})
