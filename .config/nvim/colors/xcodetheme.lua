-- Xcode-inspired syntax palette with light and dark variants.
vim.cmd('highlight clear')
if vim.fn.exists('syntax_on') == 1 then
  vim.cmd('syntax reset')
end
vim.g.colors_name = 'xcodetheme'

local light = vim.o.background == 'light'
local bg = light and '#ffffff' or ''
local surface = light and '#f6f8fa' or '#252526'
local line = light and '#eaeef2' or '#2d2d30'
local fg = light and '#24292f' or '#ffffff'
local muted = light and '#59636e' or '#858585'
local dim = light and '#57606a' or '#9d9d9d'
local comment = light and '#59636e' or '#6c7986'
local keyword = light and '#a0135b' or '#ff7ab2'
local string = light and '#b42318' or '#ff8170'
local number = light and '#806000' or '#d9c97c'
local function_color = light and '#08775f' or '#67b7a4'
local variable = light and '#0550ae' or '#67b7a4'
local constant = light and '#0550ae' or '#4eb0cc'
local type = light and '#0068a5' or '#6bdfff'
local property = light and '#08775f' or '#67b7a4'
local parameter = light and '#8250df' or '#d2a8ff'
local preprocessor = light and '#9a1e62' or '#ff7ab2'
local attribute = light and '#9a6700' or '#fd8f3f'
local operator = light and '#24292f' or '#ffffff'
local punctuation = light and '#24292f' or '#ffffff'
local url = light and '#0969da' or '#5482ff'
local error = light and '#cf222e' or '#f14c4c'
local warning = light and '#9a6700' or '#f1c232'
local info = light and '#0969da' or '#0099ff'
local hint = light and '#0550ae' or '#4eb0cc'
local border = light and '#d0d7de' or '#3e3e42'

local highlights = {
  Normal = { fg = fg, bg = bg },
  NormalNC = { fg = fg, bg = bg },
  NormalFloat = { fg = fg, bg = surface },
  FloatBorder = { fg = border, bg = surface },
  FloatTitle = { fg = function_color, bg = surface, bold = true },
  FloatFooter = { fg = muted, bg = surface },
  WinSeparator = { fg = border, bg = bg },

  Cursor = { fg = light and '#ffffff' or bg, bg = '#ff5257' },
  CursorLine = { bg = line },
  CursorColumn = { bg = line },
  CursorLineNr = { fg = keyword, bold = true },
  LineNr = { fg = muted, bg = bg },
  SignColumn = { bg = bg },
  FoldColumn = { fg = muted, bg = bg },
  ColorColumn = { bg = line },
  Visual = { bg = light and '#c9d1d9' or '#636f83' },
  Search = { fg = light and '#24292f' or '#ffcc02', bg = light and '#ffdf5d' or '#613315' },
  IncSearch = { fg = '#ffffff', bg = light and '#0969da' or '#094771' },
  CurSearch = { fg = light and '#24292f' or '#ffcc02', bg = light and '#ffdf5d' or '#613315' },
  Pmenu = { fg = light and '#24292f' or '#cccccc', bg = light and '#f6f8fa' or '#454167' },
  PmenuSel = { fg = '#ffffff', bg = light and '#8250df' or keyword },
  PmenuSbar = { bg = border },
  PmenuThumb = { bg = light and '#8c959f' or '#686868' },
  StatusLine = { fg = light and '#24292f' or '#cccccc', bg = line },
  StatusLineNC = { fg = muted, bg = line },
  TabLine = { fg = muted, bg = line },
  TabLineFill = { bg = line },
  TabLineSel = { fg = fg, bg = bg, bold = true },
  NonText = { fg = comment },
  EndOfBuffer = { fg = bg },
  Directory = { fg = light and '#0969da' or function_color, bold = light },
  MatchParen = { fg = info, bold = true },
  Folded = { fg = dim, bg = line },
  ErrorMsg = { fg = error },
  WarningMsg = { fg = warning },
  MoreMsg = { fg = info },
  Question = { fg = info },

  Comment = { fg = comment },
  Constant = { fg = constant },
  String = { fg = string },
  Character = { fg = string },
  Number = { fg = number },
  Boolean = { fg = keyword },
  Float = { fg = number },
  Identifier = { fg = fg },
  Function = { fg = function_color },
  Statement = { fg = keyword },
  Conditional = { fg = keyword },
  Repeat = { fg = keyword },
  Label = { fg = keyword },
  Operator = { fg = operator },
  Keyword = { fg = keyword },
  Exception = { fg = keyword },
  PreProc = { fg = preprocessor },
  Include = { fg = preprocessor },
  Define = { fg = preprocessor },
  Macro = { fg = attribute },
  Type = { fg = type },
  StorageClass = { fg = keyword },
  Structure = { fg = type },
  Typedef = { fg = type },
  Special = { fg = attribute },
  SpecialChar = { fg = string },
  Tag = { fg = type },
  Delimiter = { fg = punctuation },
  Underlined = { fg = url, underline = true },
  Error = { fg = error, bold = true },
  Todo = { fg = number, bold = true },

  DiagnosticError = { fg = error },
  DiagnosticWarn = { fg = warning },
  DiagnosticInfo = { fg = info },
  DiagnosticHint = { fg = hint },
  DiagnosticSignError = { fg = error, bg = bg },
  DiagnosticSignWarn = { fg = warning, bg = bg },
  DiagnosticSignInfo = { fg = info, bg = bg },
  DiagnosticSignHint = { fg = hint, bg = bg },
  DiagnosticUnderlineError = { undercurl = true, sp = error },
  DiagnosticUnderlineWarn = { undercurl = true, sp = warning },
  DiagnosticUnderlineInfo = { undercurl = true, sp = info },
  DiagnosticUnderlineHint = { undercurl = true, sp = hint },

  ['@comment'] = { fg = comment },
  ['@comment.documentation'] = { fg = comment },
  ['@comment.documentation.keyword'] = { fg = number },
  ['@variable'] = { fg = variable },
  ['@variable.builtin'] = { fg = keyword },
  ['@variable.parameter'] = { fg = parameter },
  ['@variable.member'] = { fg = property },
  ['@constant'] = { fg = constant },
  ['@constant.builtin'] = { fg = constant },
  ['@constant.macro'] = { fg = constant },
  ['@string'] = { fg = string },
  ['@string.escape'] = { fg = string },
  ['@character'] = { fg = string },
  ['@number'] = { fg = number },
  ['@boolean'] = { fg = keyword },
  ['@type'] = { fg = type },
  ['@type.builtin'] = { fg = type },
  ['@attribute'] = { fg = attribute },
  ['@property'] = { fg = property },
  ['@module'] = { fg = type },
  ['@function'] = { fg = function_color },
  ['@function.call'] = { fg = function_color },
  ['@function.method'] = { fg = function_color },
  ['@function.method.call'] = { fg = function_color },
  ['@function.builtin'] = { fg = function_color },
  ['@function.macro'] = { fg = attribute },
  ['@method'] = { fg = function_color },
  ['@method.call'] = { fg = function_color },
  ['@constructor'] = { fg = type },
  ['@keyword'] = { fg = keyword },
  ['@keyword.function'] = { fg = keyword },
  ['@keyword.type'] = { fg = keyword },
  ['@keyword.modifier'] = { fg = keyword },
  ['@keyword.import'] = { fg = preprocessor },
  ['@keyword.directive'] = { fg = preprocessor },
  ['@keyword.return'] = { fg = keyword },
  ['@keyword.conditional'] = { fg = keyword },
  ['@keyword.conditional.ternary'] = { fg = keyword },
  ['@keyword.repeat'] = { fg = keyword },
  ['@keyword.exception'] = { fg = keyword },
  ['@keyword.coroutine'] = { fg = keyword },
  ['@keyword.operator'] = { fg = keyword },
  ['@operator'] = { fg = operator },
  ['@punctuation.delimiter'] = { fg = punctuation },
  ['@punctuation.bracket'] = { fg = punctuation },
  ['@punctuation.special'] = { fg = punctuation },
  ['@tag'] = { fg = type },
  ['@tag.attribute'] = { fg = attribute },
  ['@markup.raw'] = { fg = string },
  ['@markup.link.url'] = { fg = url, underline = true },

  ['@lsp.type.class'] = { fg = type },
  ['@lsp.type.enum'] = { fg = type },
  ['@lsp.type.enumMember'] = { fg = constant },
  ['@lsp.type.function'] = { fg = function_color },
  ['@lsp.type.interface'] = { fg = type },
  ['@lsp.type.keyword'] = { fg = keyword },
  ['@lsp.typemod.keyword.defaultLibrary'] = { fg = keyword },
  ['@lsp.type.macro'] = { fg = attribute },
  ['@lsp.type.decorator'] = { fg = attribute },
  ['@lsp.type.method'] = { fg = function_color },
  ['@lsp.type.namespace'] = { fg = type },
  ['@lsp.type.parameter'] = { fg = parameter },
  ['@lsp.type.property'] = { fg = property },
  ['@lsp.type.struct'] = { fg = type },
  ['@lsp.type.type'] = { fg = type },
  ['@lsp.type.typeParameter'] = { fg = type },
  ['@lsp.type.variable'] = { fg = variable },
  ['@lsp.mod.readonly'] = { fg = constant },
  ['@lsp.typemod.variable.readonly'] = { fg = constant },
  ['@lsp.mod.static'] = { fg = constant },
  ['@lsp.mod.deprecated'] = { fg = dim, strikethrough = true },
}

-- Give file-tree names, icons, and status markers distinct colors on white.
if light then
  highlights.NvimTreeNormal = { fg = fg, bg = bg }
  highlights.NvimTreeNormalNC = { fg = fg, bg = bg }
  highlights.NvimTreeEndOfBuffer = { fg = muted, bg = bg }
  highlights.NvimTreeFolderName = { fg = '#24292f', bold = true }
  highlights.NvimTreeOpenedFolderName = { fg = '#6639ba', bold = true }
  highlights.NvimTreeFolderIcon = { fg = '#0969da' }
  highlights.NvimTreeOpenedFolderIcon = { fg = '#6639ba' }
  highlights.NvimTreeRootFolder = { fg = '#0550ae', bold = true }
  highlights.NvimTreeFolderArrowClosed = { fg = '#57606a' }
  highlights.NvimTreeFolderArrowOpen = { fg = '#57606a' }
  highlights.NvimTreeIndentMarker = { fg = '#8c959f' }
  highlights.NvimTreeFileIcon = { fg = '#57606a' }
  highlights.NvimTreeExecFile = { fg = '#116329' }
  highlights.NvimTreeImageFile = { fg = '#6639ba' }
  highlights.NvimTreeSpecialFile = { fg = '#9a6700' }
  highlights.NvimTreeSymlink = { fg = '#0969da' }
  highlights.NvimTreeGitNew = { fg = '#1a7f37' }
  highlights.NvimTreeGitDirty = { fg = '#9a6700' }
  highlights.NvimTreeGitDeleted = { fg = '#cf222e' }
  highlights.NvimTreeGitStaged = { fg = '#1a7f37' }
  highlights.NvimTreeGitRenamed = { fg = '#6639ba' }
  highlights.NvimTreeGitIgnored = { fg = '#6e7781' }
  highlights.NvimTreeGitMerge = { fg = '#bc4c00' }
  highlights.NvimTreeGitConflict = { fg = '#cf222e' }
end

for group, style in pairs(highlights) do
  vim.api.nvim_set_hl(0, group, style)
end

