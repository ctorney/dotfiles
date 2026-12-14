require("config.options")
require("config.keymaps")

-- require("plugins.lualine")
-- require("plugins.ui")
-- require("plugins.snacks")
-- require("plugins.tools")
-- require("plugins.ai")
-- require("plugins.slime")
-- require("plugins.treesitter")


require("plugins")
-- vim.pack.update() 

if vim.env.NVIM_APPNAME == 'nvim-remote' then
    vim.env.PATH = '/home/staff1/ctorney/.nvm/versions/node/v24.10.0/bin:' .. vim.env.PATH
end
