-- [[ Colorschemes ]]
-- Multiple colorschemes managed by themery.nvim
return {
  -- koda.nvim - A minimalist Neovim theme
  -- https://github.com/oskarnurm/koda.nvim
  {
    'oskarnurm/koda.nvim',
    lazy = false,
    priority = 1000,
    config = function()
      require('koda').setup {
        transparent = true,
      }
    end,
  },

  -- yugen.nvim
  -- https://github.com/bettervim/yugen.nvim
  {
    'bettervim/yugen.nvim',
    lazy = false,
    priority = 1000,
  },

  -- oasis.nvim - Dual-mode colorscheme with multiple variants
  -- https://github.com/uhs-robert/oasis.nvim
  {
    'uhs-robert/oasis.nvim',
    lazy = false,
    priority = 1000,
    config = function()
      require('oasis').setup {
        transparency = false,
      }
    end,
  },
}
