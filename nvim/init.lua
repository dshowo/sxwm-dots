vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "pitch_ember"

local p = {
  bg = "#000000",
  surface = "#121214",
  subtle = "#1d1f24",
  muted = "#5c606a",
  fg = "#d6d8de",
  fg_dim = "#9ea3b0",
  magenta = "#d48cb5",
  sky = "#7fb5d5",
  sage = "#94c4a2",
  amber = "#dfb07a",
  teal = "#7ac2be",
  coral = "#e07a7a",
}

local groups = {
  -- Core UI
  Normal = { fg = p.fg, bg = p.bg },
  NormalFloat = { fg = p.fg, bg = p.surface },
  FloatBorder = { fg = p.muted, bg = p.surface },
  CursorLine = { bg = p.surface },
  CursorLineNr = { fg = p.amber, bold = true },
  LineNr = { fg = p.muted },
  SignColumn = { bg = p.bg },
  StatusLine = { fg = p.fg, bg = p.surface },
  StatusLineNC = { fg = p.muted, bg = p.bg },
  VertSplit = { fg = p.subtle },
  WinSeparator = { fg = p.subtle },
  Pmenu = { fg = p.fg_dim, bg = p.surface },
  PmenuSel = { fg = p.bg, bg = p.sky, bold = true },
  Visual = { bg = p.subtle },
  Search = { fg = p.bg, bg = p.amber },
  IncSearch = { fg = p.bg, bg = p.teal },
  MatchParen = { fg = p.amber, bg = p.subtle, bold = true },

  -- Syntax
  Comment = { fg = p.muted, italic = true },
  Constant = { fg = p.amber },
  String = { fg = p.sage },
  Character = { fg = p.sage },
  Number = { fg = p.amber },
  Boolean = { fg = p.amber },
  Identifier = { fg = p.fg },
  Function = { fg = p.sky },
  Statement = { fg = p.magenta },
  Keyword = { fg = p.magenta },
  Operator = { fg = p.fg_dim },
  Type = { fg = p.teal },
  Special = { fg = p.teal },
  Delimiter = { fg = p.fg_dim },

  -- Diagnostics & Git
  DiagnosticError = { fg = p.coral },
  DiagnosticWarn = { fg = p.amber },
  DiagnosticInfo = { fg = p.sky },
  DiagnosticHint = { fg = p.teal },
  DiffAdd = { fg = p.sage, bg = "#0d1c13" },
  DiffChange = { fg = p.amber, bg = "#1c170d" },
  DiffDelete = { fg = p.coral, bg = "#1f0e0e" },

  -- Treesitter & LSP links
  ["@variable"] = { link = "Identifier" },
  ["@variable.builtin"] = { fg = p.coral, italic = true },
  ["@function.call"] = { link = "Function" },
  ["@keyword.return"] = { fg = p.magenta, italic = true },
  ["@type.builtin"] = { fg = p.teal, italic = true },
  ["@punctuation.bracket"] = { fg = p.fg_dim },
  ["@tag"] = { fg = p.magenta },
  ["@attribute"] = { fg = p.amber },
}

for group, opts in pairs(groups) do
  vim.api.nvim_set_hl(0, group, opts)
end

