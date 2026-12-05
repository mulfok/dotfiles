local function directory()
	return vim.fn.getcwd()
end

require("lualine").setup({
	options = {
		icons_enabled = false,
		theme = "auto",
	},
	sections = {
		lualine_a = {'mode'},
		lualine_b = {'branch', 'diff', 'diagnostics'},
		lualine_c = {directory},
		lualine_x = {},
		lualine_y = {'filetype'},
		lualine_z = {'progress', 'location'}
	},
})
