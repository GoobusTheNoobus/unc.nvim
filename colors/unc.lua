local M = {}

M.colors = {
	bg = "#171717",
	fg = "#D4D4D4",
	keyword = "#C586C0",
	string = "#CE9178",
	comment = "#777777",
	number = "#B5CEA8",
}

function M.setup()
	local c = M.colors

	vim.cmd.highlight("clear")
	vim.g.colors_name = "unc"

	local highlights = {
		Normal = { fg = c.fg, bg = c.bg },
		Keyword = { fg = c.keyword },
		String = { fg = c.string },
		Comment = { fg = c.comment },
		Number = { fg = c.number },

		["@keyword"] = { fg = c.keyword },
		["@string"] = { fg = c.string },
		["@comment"] = { fg = c.comment },
		["@number"] = { fg = c.number },
		["@variable"] = { fg = c.fg },
		["@function"] = { fg = c.fg },
		["@function.call"] = { fg = c.fg },
		["@function.method"] = { fg = c.fg },
		["@function.method.call"] = { fg = c.fg },
	}

	for group, opts in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, opts)
	end
end

M.setup()
