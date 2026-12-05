vim.lsp.config("tinymist", {
	settings = {
		formatterMode = "typstyle",  -- formatter for Typst files
		exportPdf = "never",        -- onSave or onType
	},
})

vim.lsp.enable({
	"tinymist",
	"gdscript",
	"html",
	"cssls",
	"lua",
})

-- Autocompletion popup
vim.opt.completeopt = { "menu", "menuone", "noselect", "popup" }

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end
	end,
})

-- LSP Folding
if client and client:supports_method("textDocument/foldingRange") then
	local win = vim.api.nvim_get_current_win()
	vim.wo[win][0].foldmethod = "expr"
	vim.wo[win][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
end

-- Highlighting
vim.api.nvim_set_hl(0, "@lsp.mod.strong.typst", { bold = true })
vim.api.nvim_set_hl(0, "@lsp.mod.emph.typst", { italic = true })
