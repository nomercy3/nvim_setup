-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end

---@type vim.Option
local rtp = vim.opt.rtp
rtp:prepend(lazypath)

require('lazy').setup {
  spec = {
    { import = 'plugins' },
    -- Uncomment the line below to enable all kickstart plugins:
    -- { import = 'kickstart.plugins' },
    --
    -- Or import individual kickstart plugins:
    { import = 'kickstart.plugins.autopairs' },
    { import = 'kickstart.plugins.debug' },
    { import = 'kickstart.plugins.indent_line' },
    { import = 'kickstart.plugins.lint' },
    { import = 'kickstart.plugins.gitsigns' }, -- Enhanced gitsigns with keymaps
  },

  checker = {
    enabled = true,
    notify = false,
  },
}
