require("triptych").setup({
	mappings = {
		nav_left = "n",
		nav_right = { "i", "<CR>" },

		toggle_hidden = "<leader>.",

		quit = { "q", "<ESC>" },
	},
	options = {
		show_hidden = false,
		file_icons = {
			enabled = false,
		},
	},
})

vim.keymap.set({ "n" }, "<leader>e", "<cmd>Triptych<cr>", { desc="Toggle explorer" })

