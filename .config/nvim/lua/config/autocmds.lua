-- set preferences for text writing on certain file types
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
		
		--[[ move by screen line instead of true line
		-- currently doesn't do anything, as I bind these in colemak.lua
		local opts = { buffer = true }
		vim.keymap.set({ "n", "x" }, "e", "gj", opts)
		vim.keymap.set({ "n", "x" }, "u", "gk", opts)

		vim.keymap.set({ "n", "x" }, "L", "g^", opts)
		vim.keymap.set({ "n", "x" }, "Y", "g$", opts)
		]]

		-- auto punctuation while in insert mode
		vim.keymap.set("i", "<<", "«", { buffer = true })
		vim.keymap.set("i", ">>", "»", { buffer = true })
	end,
})

-- set indent preferences explicitly
local _tabstop = 4
local _realTab = true
local _indent = {
	"html",
	"css",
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

