vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.g.mapleader = " "

require("colemak").setup()

require("config.options")
require("config.keymaps")
require("config.autocmds")

-- plugins and packs
vim.pack.add({
	-- packs
	{ src = "https://github.com/nvim-mini/mini.nvim" },
	{ src = "https://github.com/folke/snacks.nvim" },

	-- plugins
	{ src = "https://codeberg.org/andyg/leap.nvim" },
	{ src = "https://github.com/catgoose/nvim-colorizer.lua" },
	{ src = "https://github.com/folke/which-key.nvim" },
	{ src = "https://github.com/ibhagwan/fzf-lua" },
	{ src = "https://github.com/kawre/neotab.nvim" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/obsidian-nvim/obsidian.nvim" },
	{ src = "https://github.com/shortcuts/no-neck-pain.nvim" },
	{ src = "https://github.com/simonmclean/triptych.nvim" },
	{ src = "https://github.com/sphamba/smear-cursor.nvim" },

	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/chomosuke/typst-preview.nvim" },

	{ src = "https://github.com/rktjmp/lush.nvim" },
	{ src = "https://github.com/edeneast/nightfox.nvim" },
	{ src = "https://github.com/zenbones-theme/zenbones.nvim" },
	{ src = "https://github.com/tan-wei/zimablue.nvim" },
})

require("plugins.colorizer")
require("plugins.fzf")
require("plugins.leap")
require("plugins.neotab")
require("plugins.no-neck-pain")
require("plugins.obsidian")
require("plugins.surround")
require("plugins.triptych")
require("plugins.lualine")

require("plugins.simple")

-- themes
require("zimablue").setup()
require("nightfox").setup({
	options = {
		styles = {
			comments = "bold",
			keywords = "bold",
			types = "italic,bold",
		},
	},
})

MiniMisc.setup_termbg_sync()
vim.opt.background = "dark"
vim.cmd.colorscheme("minispring")

require("plugins.lsp") -- needs to go after colorschemes

