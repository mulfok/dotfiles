require("mini.pairs").setup()
require("mini.comment").setup()
require("mini.icons").setup()
require("mini.misc").setup()
require("mini.statusline").setup({ show_icons = false })
require("mini.tabline").setup({ show_icons = false })
require("mini.surround").setup({
	mappings = {
		add 		= "<leader>sa", -- Add surrounding in Normal and Visual modes
		delete 		= "<leader>sd", -- Delete surrounding
		find 		= "<leader>sf", -- Find surrounding (to the right)
		find_left 	= "<leader>sF", -- Find surrounding (to the left)
		highlight 	= "<leader>sh", -- Highlight surrounding
		replace 	= "<leader>sr", -- Replace surrounding

		suffix_last = "l", -- Suffix to search with "prev" method
		suffix_next = "n", -- Suffix to search with "next" method
	},
})

require("typst-preview").setup()

