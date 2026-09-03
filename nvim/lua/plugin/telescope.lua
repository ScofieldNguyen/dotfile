return {
	{
		"nvim-telescope/telescope.nvim",
		branch = "0.1.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		config = function()
			require("telescope").setup({
				defaults = {
					layout_strategy = "vertical",
					layout_config = {
						width = 0.8,
						height = 0.9,
						preview_height = 0.6,
						preview_cutoff = 40,
					},
					preview = {
						treesitter = false,
					},
				},
				pickers = {
					live_grep = {
						additional_args = { "--fixed-strings" },
					},
				},
			})
		end,
	},
}
