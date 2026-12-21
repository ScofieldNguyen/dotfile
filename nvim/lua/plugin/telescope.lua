return {
	{
		"nvim-telescope/telescope.nvim",
		branch = "0.1.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope-ui-select.nvim",
		},
		config = function()
			require("telescope").setup({
				defaults = {
					layout_strategy = "vertical",
					layout_config = {
						width = 0.8,
						height = 0.9,
						preview_cutoff = 40,
						vertical = {
							preview_height = 0.6,
						},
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
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({
							layout_config = { width = 0.5, height = 0.4 },
						}),
					},
				},
			})
			require("telescope").load_extension("ui-select")
		end,
	},
}
