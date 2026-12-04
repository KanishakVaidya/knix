-- vibrantink.nvim
-- Basic Neovim colorscheme

vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "vibrantink"
vim.o.termguicolors = true

-- Palette
local colors = {
  fg = '#ffffff',
  bg = '#000000',
  
  fg1 = '#f0f0f0',
  bg1 = '#101010',

  grey = '#878787',
  lightgrey = '#e5e5e5',

  orange = '#cc7832',
  lime = '#ccff04',
  gold = '#ffc66d',
  blue = '#8da6ce',
  purple = '#9933cc',

  red = '#ff6666',
  green = '#a5c25c',
  yellow = '#ffee98',
  pink = '#ff00ff',
  cyan = '#55cccc',

}

-- Highlight helper
local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Editor
hi("Normal",       { fg = colors.fg, bg = colors.bg })

hi("ColorColumn",       { bg = colors.bg1 })
hi("CursorLine",       { bg = colors.bg1 })

hi("Comment", { fg = colors.purple, bg = colors.bg1, italic = true })

hi("Constant", { fg = colors.yellow })
hi("String", { fg = colors.green })
hi("Character", { fg = colors.yellow })
hi("Number", { fg = colors.yellow })
hi("Boolean", { fg = colors.yellow })
hi("Float", { fg = colors.yellow })

hi("Identifier", { fg = colors.gold })
hi("Function", { fg = colors.blue })

hi("Statement", { fg = colors.orange, bold = false })
hi("Conditional", { fg = colors.orange, bold = false })
hi("Repeat", { fg = colors.orange, bold = false })
hi("Label", { fg = colors.orange, bold = false })
hi("Operator", { fg = colors.grey, bold = true })
hi("Keyword", { fg = colors.grey, bold = false })
hi("Exception", { fg = colors.orange, bold = false })

hi("PreProc" , { fg = colors.orange })
hi("Include" , { fg = colors.orange })
hi("Define" , { fg = colors.orange })
hi("Macro" , { fg = colors.orange })
hi("PreCondit" , { fg = colors.orange })


hi("Type", { fg = colors.blue })
hi("StorageClass", { fg = colors.blue })
hi("Structure", { fg = colors.blue })
hi("Typedef", { fg = colors.blue })


hi("Special", { fg = colors.fg })
hi("SpecialChar", { fg = colors.cyan })
hi("Tag", { fg = colors.cyan })
hi("Delimiter", { fg = colors.fg })
hi("SpecialComment", { fg = colors.cyan })
hi("Debug", { fg = colors.cyan })

hi("Todo", { fg = colors.bg, bg = colors.yellow, bold=true })
hi("Added", { fg = colors.green})
hi("Changed", { fg = colors.cyan })
hi("Removed", { fg = colors.red })
