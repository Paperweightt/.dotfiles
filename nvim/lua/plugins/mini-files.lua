return {
  'nvim-mini/mini.files',
  version = false,
  config = function()
    require("mini.files").setup({
      mappings = {
        close       = 'q',
        go_in       = '""',
        go_in_plus  = '<CR>',
        go_out      = '-',
        go_out_plus = '""',
        mark_goto   = "''",
        mark_set    = "''",
        reset       = '<BS>',
        reveal_cwd  = '@',
        show_help   = 'g?',
        synchronize = '=',
        trim_left   = '""',
        trim_right  = '""',
      },
      windows = {
        max_number = 1,
      }
    })

    vim.keymap.set('n', '-', function()
      local current_file = vim.api.nvim_buf_get_name(0)
      if current_file == "" then
        require("mini.files").open(nil, false)
      else
        require("mini.files").open(current_file, false)
      end
    end)

    vim.keymap.set('n', '<C-CR>', function()
      local entry = require("mini.files").get_fs_entry()

      if entry.type == 'file' then
        vim.system({ 'explorer.exe', entry.path }, { detach = true })
      else
        os.execute('start FPilot.exe ' .. entry.path)
      end
    end)
  end
}
