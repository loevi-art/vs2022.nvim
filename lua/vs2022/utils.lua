local utils = {}

utils.terminal = function(colors)
  -- dark
  vim.g.terminal_color_0 = colors.vsBack
  vim.g.terminal_color_8 = colors.vsGray

  -- light
  vim.g.terminal_color_7 = colors.vsFront
  vim.g.terminal_color_15 = colors.vsFront

  -- colors
  vim.g.terminal_color_1 = colors.vsRed
  vim.g.terminal_color_9 = colors.vsRed

  vim.g.terminal_color_2 = colors.vsGreen
  vim.g.terminal_color_10 = colors.vsGreen

  vim.g.terminal_color_3 = colors.vsYellow
  vim.g.terminal_color_11 = colors.vsYellow

  vim.g.terminal_color_4 = colors.vsBlue
  vim.g.terminal_color_12 = colors.vsBlue

  vim.g.terminal_color_5 = colors.vsPink
  vim.g.terminal_color_13 = colors.vsPink

  vim.g.terminal_color_6 = colors.vsBlueGreen
  vim.g.terminal_color_14 = colors.vsBlueGreen
end

return utils
