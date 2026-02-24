-- themery.nvim - Theme switcher
-- https://github.com/zaldih/themery.nvim
return {
  'zaldih/themery.nvim',
  lazy = false,
  priority = 999, -- Load after colorschemes but before everything else
  config = function()
    require('themery').setup {
      themes = {
        {
          name = 'Koda Dark (Transparent)',
          colorscheme = 'koda',
          before = [[
            vim.o.background = 'dark'
            require('koda').setup({ transparent = true })
          ]],
        },
        {
          name = 'Koda Light',
          colorscheme = 'koda',
          before = [[
            vim.o.background = 'light'
            require('koda').setup({ transparent = false })
          ]],
        },
        {
          name = 'Yugen',
          colorscheme = 'yugen',
        },
        {
          name = 'Oasis (blue)',
          colorscheme = 'oasis',
          before = [[
            require('oasis').setup({ transparency = false })
          ]],
        },
        {
          name = 'Oasis (sol)',
          colorscheme = 'oasis-sol',
          before = [[
            require('oasis').setup({ transparency = false })
          ]],
        },
        {
          name = 'Oasis (desert)',
          colorscheme = 'oasis-desert',
          before = [[
            require('oasis').setup({ transparency = false })
          ]],
        },
      },
      livePreview = true, -- Apply theme while browsing
    }
  end,
}
