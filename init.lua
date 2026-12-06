-- Define config table to be able to pass data between scripts
_G.Config = {}

-- User in autocmd to set window title prefix before filename.
_G.Config.windowtitle = 'Custom'

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Define custom autocommand group and helper to create an autocommand.
local gr = vim.api.nvim_create_augroup('custom-config', {})
_G.Config.new_autocmd = function(event, pattern, callback, desc)
  local opts = { group = gr, pattern = pattern, callback = callback, desc = desc }
  vim.api.nvim_create_autocmd(event, opts)
end

-- Source config files.
require("config.options")  -- Options and misc config.
require("config.lazy")     -- Lazy.nvim config
require("config.keymaps")
require("config.shared-keymaps")

-- If run embedded in VSCode use these specific settings and skip not useful ones.
if vim.g.vscode then
  require("config.vscode")
  return
end

require("config.autocmds")
require("config.commands")
require("config.lsp_hover").setup({
  ["^lua_ls"] = {
    border_hl = "Special"
  }
});
require("plugins.local.breeze").setup()

-- Enable with defaults.
require('vim._core.ui2').enable({
  enable = true, -- Whether to enable or disable the UI.
  msg = { -- Options related to the message module.
    ---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
    ---or table mapping |ui-messages| kinds, triggers and IDs to a target.
    ---Table keys are matched as a Lua pattern to the message ID. 'default'
    ---mapping applies to any omitted kind: { default = 'cmd', progress = 'msg' }.
    targets = 'cmd',
    dialog = { -- Options related to dialog window.
      height = 0.5, -- Maximum height.
    },
    msg = { -- Options related to msg window.
      height = 0.5, -- Maximum height.
    },
    pager = { -- Options related to message window.
      height = 0.999, -- Maximum height.
    },
  },
})

-- Start server so can open files in terminal with Neovim without having to open
-- them in different process.
if not vim.v.servername or vim.v.servername == '' then
  vim.fn.serverstart(string.format("/tmp/nvim.%d", vim.fn.getpid()))
end
