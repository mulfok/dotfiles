require("mini.comment").setup()
require("mini.icons").setup()
require("mini.misc").setup()
require("mini.pairs").setup()
-- require("mini.statusline").setup({ show_icons = false })
require("mini.tabline").setup({ show_icons = false })

require("snacks").setup({
	image = {
		enabled = true,
	},
})

require("typst-preview").setup()
require("which-key").setup({
	preset = "helix",
	delay = 0,
	win = {
		border = "none"
	},
})
