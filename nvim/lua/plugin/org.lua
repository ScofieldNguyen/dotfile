return {
	{
		"nvim-orgmode/orgmode",
		event = "VeryLazy",
		ft = { "org" },
		config = function()
			require("orgmode").setup({
				org_startup_folded = "showeverything",
				org_agenda_files = "~/orgfiles/**/*",
				org_default_notes_file = "~/orgfiles/refile.org",
				org_deadline_warning_days = 0,
				mappings = {
					org = {
						org_toggle_checkbox = "<leader>oX",
					},
				},
			})
		end,
	},
	{
		"nvim-orgmode/telescope-orgmode.nvim",
		dependencies = { "nvim-orgmode/orgmode", "nvim-telescope/telescope.nvim" },
		config = function()
			require("telescope").load_extension("orgmode")
		end,
	},
}
