--vs2022.nvim color scheme
local vs2022 = {}
local config = require('vs2022.config')
local theme = require('vs2022.theme')
local utils = require('vs2022.utils')

--pass setup to config
vs2022.setup = config.setup

--load color scheme with style
---@param style? string
vs2022.load = function(style)
    vim.cmd('hi clear')
    if vim.fn.exists('syntax_on') then
        vim.cmd('syntax reset')
    end

    vim.o.termguicolors = true
    vim.g.colors_name = 'vs2022'
    if config.opts.terminal_colors then
        utils.terminal(require('vs2022.colors').get_colors())
    end

    local background = style or config.opts.style
    if background then
        vim.o.background = background
    end

    theme.set_highlights(config.opts)
    theme.link_highlight()

    if config.opts.group_overrides then
        for group, val in pairs(config.opts['group_overrides']) do
            vim.api.nvim_set_hl(0, group, val)
        end
    end
end

return vs2022
