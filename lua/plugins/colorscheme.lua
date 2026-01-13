-- [[ Colorscheme ]]
-- You can easily change to a different colorscheme.
-- Change the name of the colorscheme plugin below, and then
-- change the command in the config to whatever the name of that colorscheme is.
--
-- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
return {
  'loctvl842/monokai-pro.nvim',
  priority = 1000,
  config = function()
    require('monokai-pro').setup {
      transparent_background = true,
      filter = 'octagon',
    }
    vim.cmd.colorscheme 'monokai-pro'
  end,
}
