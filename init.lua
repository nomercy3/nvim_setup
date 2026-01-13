-- Load core settings and keymaps
require 'core.set'
require 'core.remap'

-- [[ Load autocommands ]]
-- See `:help lua-guide-autocommands`
require 'config.yank-highlight'

-- Bootstrap and setup lazy.nvim plugin manager
require 'core.lazy'

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
