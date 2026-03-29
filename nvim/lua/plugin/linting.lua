return {
	{
		"mfussenegger/nvim-lint",
		config = function()
			local lint = require("lint")

			-- golangci-lint requires a package path, not a single file
			lint.linters.golangcilint.args = {
				"run",
				"--out-format=json",
				"--show-stats=false",
				function()
					return vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":h")
				end,
			}

			lint.linters_by_ft = {
				javascript = { "eslint_d" },
				javascriptreact = { "eslint_d" },
				typescript = { "eslint_d" },
				typescriptreact = { "eslint_d" },
				python = { "pylint" },
				go = { "golangcilint" },
			}

			local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

			vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
				group = lint_augroup,
				callback = function()
					-- Skip if linting is disabled globally
					if vim.g.disable_lint then
						return
					end
					lint.try_lint()
				end,
			})
		end,
	},
}
