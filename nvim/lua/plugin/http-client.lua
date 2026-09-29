return {
	"askfiy/http-client.nvim",
	ft = "http",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	init = function()
		vim.filetype.add({ extension = { http = "http" } })
	end,
	config = function()
		require("http-client").setup()

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "http",
			callback = function(ev)
				local map = function(lhs, cmd, desc)
					vim.keymap.set("n", lhs, "<cmd>HttpClient " .. cmd .. "<cr>", { buffer = ev.buf, desc = desc })
				end
				map("<leader>hr", "sendRequest", "HTTP send request")
				map("<leader>hl", "lastRequest", "HTTP replay last request")
				map("<leader>ho", "lastRender", "HTTP show last result")
				map("<leader>hx", "stopRequest", "HTTP stop requests")
			end,
		})
	end,
}
