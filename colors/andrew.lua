
-- Andrew's Theme for Neovim
-- Dark base: #000000
-- Accent: #ff922f / #ffaa5f / #3a2a10

local theme = {}

theme.colors = {
  bg        = "#000000",
  fg        = "#ffffff",
  orange    = "#ff922f",
  orange2   = "#ffaa5f",
  dark_orange = "#3a2a10",
  gray      = "#222222",
}

local c = theme.colors

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "andrew"

-- Core UI
vim.api.nvim_set_hl(0, "Normal", { bg = c.bg, fg = c.fg })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = c.bg, fg = c.fg })
vim.api.nvim_set_hl(0, "LineNr", { fg = "#555555", bg = c.bg })
vim.api.nvim_set_hl(0, "CursorLine", { bg = c.dark_orange })
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = c.orange })
vim.api.nvim_set_hl(0, "Visual", { bg = "#2a1a10" })
vim.api.nvim_set_hl(0, "StatusLine", { bg = c.bg, fg = c.orange })
vim.api.nvim_set_hl(0, "StatusLineNC", { bg = c.bg, fg = "#444444" })
vim.api.nvim_set_hl(0, "VertSplit", { fg = "#111111", bg = c.bg })
vim.api.nvim_set_hl(0, "TabLine", { bg = c.bg, fg = "#777777" })
vim.api.nvim_set_hl(0, "TabLineSel", { bg = c.bg, fg = c.orange, bold = true })
vim.api.nvim_set_hl(0, "TabLineFill", { bg = c.bg })
vim.api.nvim_set_hl(0, "Pmenu", { bg = c.bg, fg = c.orange2 })
vim.api.nvim_set_hl(0, "PmenuSel", { bg = c.dark_orange, fg = c.orange2 })
vim.api.nvim_set_hl(0, "PmenuBorder", { fg = c.orange })
vim.api.nvim_set_hl(0, "Search", { bg = c.dark_orange, fg = c.orange2, bold = true })
vim.api.nvim_set_hl(0, "IncSearch", { bg = c.orange, fg = c.bg, bold = true })

-- Borders and Focus
vim.api.nvim_set_hl(0, "WinSeparator", { fg = c.orange })
vim.api.nvim_set_hl(0, "FloatBorder", { fg = c.orange })
vim.api.nvim_set_hl(0, "Title", { fg = c.orange, bold = true })

-- Syntax Highlighting
vim.api.nvim_set_hl(0, "Comment", { fg = "#666666", italic = true })
vim.api.nvim_set_hl(0, "Constant", { fg = c.orange2 })
vim.api.nvim_set_hl(0, "String", { fg = c.orange2 })
vim.api.nvim_set_hl(0, "Function", { fg = c.orange })
vim.api.nvim_set_hl(0, "Identifier", { fg = c.orange2 })
vim.api.nvim_set_hl(0, "Statement", { fg = c.orange, bold = true })
vim.api.nvim_set_hl(0, "Type", { fg = "#ffaa5f" })
vim.api.nvim_set_hl(0, "Keyword", { fg = c.orange, bold = true })
vim.api.nvim_set_hl(0, "Operator", { fg = c.orange })
vim.api.nvim_set_hl(0, "Number", { fg = c.orange2 })

-- Diagnostics
vim.api.nvim_set_hl(0, "DiagnosticError", { fg = "#ff5555" })
vim.api.nvim_set_hl(0, "DiagnosticWarn", { fg = c.orange })
vim.api.nvim_set_hl(0, "DiagnosticInfo", { fg = c.orange2 })
vim.api.nvim_set_hl(0, "DiagnosticHint", { fg = "#888888" })

return theme
