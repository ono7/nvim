-- NOTE(jlima): Reset highlights and syntax state before applying explicit hex colorscheme.
vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "google-dark-minimal"

-- NOTE(jlima): Core palette mapped to specific RGB requirements.
local bg_subtle = "#323842"
local bg = "#1D2129"

local fg = "#D8DBE1"
-- local yellow = "#D4B976" -- NOTE(jlima): matches desaturated earthy tone and luminance of the green
local yellow = "#DCA561" -- NOTE(jlima): matches desaturated earthy tone and luminance of the green
-- local orange = "#CD916A"
-- local green = "#aec379"
local green = "#A3BE8C"
-- local orange = "#FA903E"
local orange = "#DCA561"
local purple = "#C58AF9"
local cyan = "#78D9EC"
local cmt = "#7F8996"
local bg_light = "#363840"
local bg_visual = "#42444D"
-- guifg=#1d2129 guibg=#dca561
local gray = "#A7A9B2"
-- local gray_dim = "#515A7B"
local red = "#F28B82"
local blue = "#8AB4F8"

if vim.g.neovide then
	-- NOTE(jlima): Enforce absolute opacity (FF) to block the OS compositor from
	-- gamma-shifting the background.
	-- this results in accurate colors being renderede by neovide
	vim.g.neovide_background_color = bg .. "FF"
end

-- NOTE(jlima): Map ANSI terminal colors to complementary palette for integrated shells.
vim.g.terminal_color_0 = "#2C323D" -- Distinct dark slate (was `bg` #1D2129)
vim.g.terminal_color_1 = red
vim.g.terminal_color_2 = green
vim.g.terminal_color_3 = yellow
vim.g.terminal_color_4 = blue
vim.g.terminal_color_5 = purple
vim.g.terminal_color_6 = cyan
vim.g.terminal_color_7 = fg -- Standard white (#D8DBE1)
vim.g.terminal_color_8 = cmt -- Bright black / dim gray (#7F8996)
vim.g.terminal_color_9 = red
vim.g.terminal_color_10 = green
vim.g.terminal_color_11 = yellow
vim.g.terminal_color_12 = blue
vim.g.terminal_color_13 = purple
vim.g.terminal_color_14 = cyan
vim.g.terminal_color_15 = "#ECEFF4" -- Pure bright white for bold/bright ANSI output

-- NOTE(jlima): Apply strict monochrome mapping with explicit callouts for strings, numbers, and core keywords.
local hl_groups = {
	Normal = { fg = fg, bg = bg },
	NormalFloat = { fg = fg, bg = "none" },
	FloatBorder = { fg = bg_light, bg = "none" },
	Visual = { bg = orange, fg = bg },
	CursorLine = { bg = bg_light },
	LineNr = { fg = gray, bg = bg },
	CursorLineNr = { fg = yellow, bg = bg_light, bold = true },
	SignColumn = { bg = "none" },
	WinSeparator = { fg = gray, bg = "none" },
	StatusLine = { fg = fg, bg = bg_light },
	StatusLineNC = { fg = gray, bg = bg_subtle },
	Search = { fg = bg, bg = yellow },
	CurSearch = { fg = bg, bg = purple, bold = false },
	MatchParen = { fg = bg, bg = purple, bold = false },

	Comment = { fg = cmt, italic = true },
	Constant = { fg = fg },
	ModeMsg = { fg = fg },
	String = { fg = green },
	Number = { fg = purple },
	Float = { fg = purple },
	Identifier = { fg = fg },
	Statement = { fg = yellow, bold = true },
	Keyword = { fg = yellow, bold = true },
	Operator = { fg = fg },
	Delimiter = { fg = fg },
	Special = { fg = fg },
	PreProc = { fg = fg },

	-- NOTE(jlima): Base UI groups used as fallbacks by legacy markdown syntax and plugins.
	Title = { fg = yellow, bold = true },
	Underlined = { fg = blue, underline = true },
	Todo = { fg = yellow, bg = bg, bold = true },

	Type = { fg = fg },
	Function = { fg = fg },

	["@type"] = { fg = blue },
	["@type.go"] = {},
	["@type.builtin"] = { fg = blue },
	["@number"] = { fg = red },
	["@function"] = { fg = fg },
	["@function.call"] = { fg = fg },
	["@function.builtin"] = { fg = fg },
	["@variable"] = { fg = fg },
	["@variable.parameter"] = { fg = fg },
	["@variable.builtin"] = { fg = fg },
	["@property"] = { fg = fg },
	["@punctuation"] = { fg = fg },
	["@operator"] = { fg = fg },
	["@preproc"] = { fg = fg },
	["@module"] = { fg = fg },

	["@float"] = { fg = red },
	["@string"] = { fg = green },
	["@string.special"] = { fg = green },

	["@keyword"] = { fg = yellow, bold = true },
	["@keyword.type"] = { fg = yellow, bold = true },
	["@lsp.type.keyword.yaml.ansible"] = { fg = yellow, bold = true },
	["@lsp.type.method.yaml.ansible"] = { fg = red },
	["@string.yaml"] = {},
	["@keyword.operator"] = { fg = yellow, bold = true },
	["@keyword.modifier"] = { fg = yellow, bold = true },
	["@keyword.function"] = { fg = yellow, bold = true },
	["@keyword.return"] = { fg = yellow, bold = true },
	["@keyword.conditional"] = { fg = yellow, bold = true },
	["@keyword.repeat"] = { fg = yellow, bold = true },

	-- NOTE(jlima): Tree-sitter Markdown & Markup captures (@markup.*)
	["@markup.heading"] = { fg = yellow, bold = true },
	["@markup.heading.1"] = { fg = yellow, bold = true },
	["@markup.heading.2"] = { fg = blue, bold = true },
	["@markup.heading.3"] = { fg = cyan, bold = true },
	["@markup.heading.4"] = { fg = green, bold = true },
	["@markup.heading.5"] = { fg = purple, bold = true },
	["@markup.heading.6"] = { fg = gray, bold = true },

	["@markup.strong"] = { fg = fg, bold = true },
	["@markup.italic"] = { fg = fg, italic = true },
	["@markup.strikethrough"] = { fg = cmt, strikethrough = true },

	["@markup.quote"] = { fg = gray, italic = true },
	["@punctuation.special.markdown"] = { fg = cmt },

	-- NOTE(jlima): Foreground-only differentiation for inline code and fenced blocks
	-- to avoid jagged per-character background shading across nested or multi-line fences.
	["@markup.raw"] = { fg = green },
	["@markup.raw.block"] = { fg = fg },
	["@markup.raw.delimiter"] = { fg = cmt },
	["@label.markdown"] = { fg = orange },

	["@markup.link"] = { fg = blue },
	["@markup.link.label"] = { fg = cyan, underline = true },
	["@markup.link.url"] = { fg = cmt, italic = true },

	["@markup.list"] = { fg = yellow, bold = true },
	["@markup.list.checked"] = { fg = green, bold = true },
	["@markup.list.unchecked"] = { fg = red, bold = true },

	-- NOTE(jlima): Legacy Vim regex markdown fallbacks when Tree-sitter is inactive.
	markdownH1 = { link = "@markup.heading.1" },
	markdownH2 = { link = "@markup.heading.2" },
	markdownH3 = { link = "@markup.heading.3" },
	markdownH4 = { link = "@markup.heading.4" },
	markdownH5 = { link = "@markup.heading.5" },
	markdownH6 = { link = "@markup.heading.6" },
	markdownHeadingDelimiter = { fg = cmt, bold = true },
	markdownCode = { fg = green },
	markdownCodeBlock = { fg = fg },
	markdownCodeDelimiter = { fg = cmt },
	markdownBlockquote = { fg = gray, italic = true },
	markdownListMarker = { fg = yellow, bold = true },
	markdownRule = { fg = cmt },
	markdownUrl = { fg = cmt, italic = true },
	markdownLinkText = { fg = cyan, underline = true },

	Pmenu = { fg = fg, bg = bg_light },
	PmenuSel = { fg = bg, bg = yellow, bold = true },
	PmenuThumb = { bg = gray },

	DiagnosticError = { fg = red },
	DiagnosticWarn = { fg = orange },
	DiagnosticInfo = { fg = blue },
	DiagnosticHint = { fg = fg },

	MiniPickNormal = { fg = fg, bg = bg },
	MiniPickBorder = { fg = gray, bg = bg },
	MiniPickMatchRanges = { fg = yellow, bold = true },
	MiniPickMatchCurrent = { bg = bg_visual },

	DiffAdd = { fg = green, bg = "none" },
	DiffText = { fg = bg, bg = yellow },
	DiffDelete = { fg = bg_subtle, bg = "none" },
	-- DiffDelete = { fg = red, bg = "none" },
	DiffChange = { bg = bg_light },
	Folded = { fg = gray, bg = bg_light },
	FoldColumn = { fg = gray, bg = "none" },
}

for group, spec in pairs(hl_groups) do
	vim.api.nvim_set_hl(0, group, spec)
end
