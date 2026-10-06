return {
	{
		url = "https://git.disroot.org/andyg/leap.nvim",
		event = "VeryLazy",
		config = function()
			require("leap").setup({
				safe_labels = {},
				max_phase_one_targets = 0,
			})
			vim.keymap.set({ "n", "x", "o" }, "s", "<Plug>(leap)", { desc = "Leap" })
		end,
	},
}
