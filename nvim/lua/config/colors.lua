-- Static mini.base16 palette (last synced from the Cobalt2 kitty theme)
local M = {}

function M.setup()
	require("mini.base16").setup({
		palette = {
			base00 = "#193549",
			base01 = "#2b4557",
			base02 = "#475d6d",
			base03 = "#9E9E9E",
			base04 = "#a3aeb6",
			base05 = "#FFFFFF",
			base06 = "#dce0e3",
			base07 = "#BCBCBC",
			base08 = "#FF8080",
			base09 = "#ffa340",
			base0A = "#FFC600",
			base0B = "#3AD900",
			base0C = "#80FCFF",
			base0D = "#00AAFF",
			base0E = "#FF628C",
			base0F = "#FFB3B3",
		},
	})
end

return M
