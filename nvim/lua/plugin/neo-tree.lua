return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	config = function()
		require("neo-tree").setup({
			close_if_last_window = true,
			window = {
				width = 30,
				mappings = {
					["/"] = "none", -- Disable filter, use normal search
					["f"] = "filter_on_submit", -- Optional: move filter to 'f' key
				},
			},
			filesystem = {
				follow_current_file = {
					enabled = true,
				},
			},
		})
	end,
}
