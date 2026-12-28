local M = {}

M.colors = {
	bg = "#202020",
	panel = "#1E1E1E",
	fg = "#e9e8ec",
	keyword = "#d588e5",
	typename = "#7a9f9f",
	string = "#9fd28d",
	string_dark = "#7a8377",
	comment = "#686570",
	number = "#cd9471",

	-- diagnostics
	error = "#b0665e",
	warning = "#959569",
	info = "#564b74",
	hint = "#2e6a46",
}

function M.setup()
	local c = M.colors

	vim.cmd.highlight("clear")
	vim.g.colors_name = "unc"

	local highlights = {
		Directory = { fg = c.fg },
		Normal = { fg = c.fg, bg = c.bg },
		Keyword = { fg = c.keyword, bold = true },
		String = { fg = c.string },
		Comment = { fg = c.comment },
		Number = { fg = c.number },
		Identifier = { fg = c.fg },
		Delimiter = { fg = c.fg },
		Type = { fg = c.typename },
		Statement = { fg = c.fg },
		Constant = { fg = c.typename },
		Special = { fg = c.typename },
		PreProc = { fg = c.fg },
		Operator = { fg = c.fg },
		Function = { fg = c.fg },

		WinBar = { fg = c.fg, bg = c.panel },
		WinBarNC = { fg = c.fg, bg = c.panel },

		NormalFloat = { fg = c.fg, bg = c.panel },
		FloatBorder = { fg = c.fg, bg = c.panel },
		WinSeparator = { fg = c.comment, bg = c.bg },
		TerminalNormal = { fg = c.fg, bg = c.panel },

		NeoTreeNormal = { fg = c.fg, bg = c.panel },
		NeoTreeNormalNC = { fg = c.fg, bg = c.panel },
		NeoTreeEndOfBuffer = { fg = c.fg, bg = c.panel },
		NeoTreeWinSeparator = { fg = c.fg, bg = c.panel },
		NeoTreeDirectoryName = { fg = c.fg },
		NeoTreeFileName = { fg = c.fg },
		NeoTreeGitAdded = { fg = c.string },
		NeoTreeGitModified = { fg = c.number },
		NeoTreeGitDeleted = { fg = c.comment },
		NeoTreeGitRenamed = { fg = c.typename },
		NeoTreeGitUntracked = { fg = c.string_dark },
		NeoTreeGitUnstaged = { fg = c.number },
		NeoTreeGitStaged = { fg = c.string },
		NeoTreeGitConflict = { fg = c.keyword },
		NeoTreeGitIgnored = { fg = c.comment },

		SnacksPickerGitStatusStaged = { fg = c.keyword },
		SnacksPickerGitStatusUnstaged = { fg = c.fg },
		SnacksPickerGitStatusUntracked = { fg = c.comment },
		SnacksPickerGitStatusDeleted = { fg = c.comment },
		SnacksPickerGitStatusAdded = { fg = c.string },
		SnacksPickerGitStatusModified = { fg = c.string_dark },
		SnacksPickerGitStatusIgnored = { fg = c.comment },

		SignColumn = { bg = c.bg },
		LineNr = { fg = c.comment },
		CursorLineNr = { fg = c.fg },
		StatusLine = { fg = c.fg, bg = c.panel },
		StatusLineNC = { fg = c.fg, bg = c.panel },

		-- Diagnostic messages
		DiagnosticError = { fg = c.error },
		DiagnosticWarn = { fg = c.warning },
		DiagnosticInfo = { fg = c.info },
		DiagnosticHint = { fg = c.hint },

		-- Underlines
		DiagnosticUnderlineError = { undercurl = true, sp = c.error },
		DiagnosticUnderlineWarn = { undercurl = true, sp = c.warning },
		DiagnosticUnderlineInfo = { undercurl = true, sp = c.info },
		DiagnosticUnderlineHint = { undercurl = true, sp = c.hint },

		-- Signs in the gutter
		DiagnosticSignError = { fg = c.error },
		DiagnosticSignWarn = { fg = c.warning },
		DiagnosticSignInfo = { fg = c.info },
		DiagnosticSignHint = { fg = c.hint },

		["@type"] = { fg = c.typename },
		["@type.builtin"] = { fg = c.typename },
		["@type.definition"] = { fg = c.typename },

		["@keyword"] = { fg = c.keyword, bold = true },
		["@string"] = { fg = c.string },
		["@string.escape"] = {
			fg = c.string_dark,
		},

		["@string.special"] = {
			fg = c.string_dark,
		},
		["@character.printf"] = {
			fg = c.string_dark,
		},
		["@comment"] = { fg = c.comment },
		["@number"] = { fg = c.number },
		["@character"] = { fg = c.string },

		["@variable"] = { fg = c.fg },
		["@variable.builtin"] = { fg = c.fg },
		["@constant"] = { fg = c.typename },
		["@property"] = { fg = c.fg },

		["@function"] = { fg = c.fg },
		["@function.call"] = { fg = c.fg },
		["@function.method"] = { fg = c.fg },
		["@function.method.call"] = { fg = c.fg },

		["@punctuation.delimiter"] = { fg = c.fg },
		["@punctuation.bracket"] = { fg = c.fg },
		["@punctuation.special"] = { fg = c.fg },
		["@constructor.lua"] = { fg = c.fg },
	}

	for group, opts in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, opts)
	end

	local terminal_group = vim.api.nvim_create_augroup("unc_terminal", { clear = true })
	vim.api.nvim_create_autocmd("TermOpen", {
		group = terminal_group,
		callback = function()
			vim.wo.winhighlight = "Normal:TerminalNormal,NormalNC:TerminalNormal"
		end,
	})
end

M.setup()
