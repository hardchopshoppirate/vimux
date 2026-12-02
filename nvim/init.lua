--[[
=====================================================================
==================== READ THIS BEFORE CONTINUING ====================
=====================================================================

This Kickstart config has been modularized into separate files:
  - lua/config/options.lua   - Vim settings and options
  - lua/config/autocmds.lua  - Autocommands
  - lua/config/lazy.lua      - Plugin manager and plugin configs
  - lua/keymaps/             - Keymaps organized by category
  - lua/kickstart/plugins/   - Kickstart-provided plugins
  - lua/custom/plugins/      - Your custom plugins
  - ftplugin/                - Filetype-specific settings

For more information about Kickstart, see:
https://github.com/nvim-lua/kickstart.nvim
=====================================================================
--]]

-- Load core configuration
require 'config.options'
require 'config.autocmds'
require 'keymaps'

-- Bootstrap and configure lazy.nvim plugin manager
require 'config.lazy'

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
