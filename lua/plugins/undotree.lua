-- [[ Visualize undo history ]]
-- See: https://github.com/jiaoshijie/undotree
return {
  'jiaoshijie/undotree',
  lazy = true,
  dependencies = 'nvim-lua/plenary.nvim',
  config = function()
    require('undotree').setup {
      float_diff = true, -- Using float window for diffs
      layout = 'left_bottom',
      position = 'left',
      ignore_filetype = { 'undotree', 'undotreeDiff', 'qf', 'TelescopePrompt', 'spectre_panel', 'tsplayground' },
      window = {
        winblend = 0, -- Non-transparent window
      },
      keymaps = {
        ['j'] = 'move_next',
        ['k'] = 'move_prev',
        ['gj'] = 'move_change_next',
        ['gk'] = 'move_change_prev',
        ['<cr>'] = 'action_enter',
        ['p'] = 'enter_diffbuf',
        ['q'] = 'quit',
      },
    }
  end,
  keys = {
    { '<leader>u', "<cmd>lua require('undotree').toggle()<cr>", desc = 'Toggle [U]ndo tree' },
  },
}
