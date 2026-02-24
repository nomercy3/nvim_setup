-- mini.files - Navigate and manipulate file system
-- https://nvim-mini.org/mini.nvim/doc/mini-files.html

return {
  'echasnovski/mini.files',
  version = false,
  config = function()
    require('mini.files').setup {
      windows = {
        preview = true,
        width_focus = 30,
        width_nofocus = 15,
        width_preview = 50,
      },
      options = {
        permanent_delete = false,
      },
    }

    -- Create keymap to toggle mini.files
    vim.keymap.set('n', '<leader>e', function()
      local minifiles = require 'mini.files'
      if not minifiles.close() then
        -- If mini.files is not open, open it at current file location
        local bufname = vim.api.nvim_buf_get_name(0)
        -- Use current file path, or cwd if buffer is not a file
        local path = bufname ~= '' and vim.fn.filereadable(bufname) == 1 and bufname or vim.loop.cwd()
        minifiles.open(path)
      end
    end, { desc = 'Toggle file [E]xplorer (mini.files)' })

    -- Optional: Open mini.files at current working directory
    vim.keymap.set('n', '<leader>E', function()
      local minifiles = require 'mini.files'
      if not minifiles.close() then
        minifiles.open(vim.loop.cwd())
      end
    end, { desc = 'Toggle file [E]xplorer at cwd' })
  end,
}
