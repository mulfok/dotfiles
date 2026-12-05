-- set preferences for prose text
local _textFormats = {
	"markdown",
	"typst",
}

vim.api.nvim_create_autocmd("FileType", {
	pattern = _textFormats,
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
		vim.opt_local.breakindent = true
		
		vim.opt_local.spell = true
		vim.opt_local.spelllang = "en_gb"

		vim.opt_local.conceallevel = 2
		
		-- auto punctuation while in insert mode
		vim.keymap.set("i", "<<", "«", { buffer = true })
		vim.keymap.set("i", ">>", "»", { buffer = true })

		-- autosave in prose formats (generally has a preview window)
		vim.api.nvim_create_autocmd({ "InsertLeave", "TextChanged" }, {
			command = "silent! update",
		}) 
	end,
})

-- set indent preferences explicitly
local _tabstop = 4
local _realTab = true
local _indent = {
	"css",
	"html",
	"markdown",
	"scss",
	"typst",
}

vim.api.nvim_create_autocmd("Filetype", {
	pattern = _indent, 
	callback = function()
		vim.opt_local.tabstop = _tabstop
		vim.opt_local.shiftwidth = _tabstop
		vim.opt_local.softtabstop = _tabstop
		vim.opt_local.expandtab = not _realTab
	end,
})

vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
	callback = function()
		pcall(vim.api.nvim__redraw, { win = vim.api.nvim_get_current_win(), statuscolumn = true })
	end,
})

