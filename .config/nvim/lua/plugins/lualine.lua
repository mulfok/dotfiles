local function directory()
	return vim.fn.getcwd()
end

local function caret_position()
	local row = vim.fn.line(".")
	local col = vim.fn.col(".")

	return row .. ":" .. col
end

require("lualine").setup({
	options = {
		icons_enabled = true,
		theme = "auto",
	},
	sections = {
		lualine_a = {'mode'},
		lualine_b = {'branch', 'diff', 'diagnostics'},
		lualine_c = {directory},
		lualine_x = {},
		lualine_y = {'filetype'},
		lualine_z = {'progress', caret_position}
		-- lualine_z = {'progress', 'location'}
	},
})
