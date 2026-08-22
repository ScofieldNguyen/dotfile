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
					path_display = { "smart" },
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
