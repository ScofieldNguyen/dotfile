return {
	-- Core DAP engine — load eagerly so keymaps always work
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			dapui.setup()

			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end

			-- Override dap's process picker to use vim.ui.select (routed through Telescope)
			require("dap.utils").pick_process = function()
				local co = coroutine.running()
				local procs = {}
				local lines = vim.fn.systemlist("ps axo pid,comm 2>/dev/null")
				for _, line in ipairs(lines) do
					local pid, name = line:match("^%s*(%d+)%s+(.+)$")
					if pid and name then
						table.insert(procs, { pid = tonumber(pid), name = vim.trim(name) })
					end
				end
				vim.ui.select(procs, {
					prompt = "Attach to process",
					format_item = function(item)
						return string.format("%-8d %s", item.pid, item.name)
					end,
				}, function(choice)
					coroutine.resume(co, choice and choice.pid or nil)
				end)
				return coroutine.yield()
			end

			vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DapBreakpoint", linehl = "", numhl = "" })
			vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DapBreakpointCondition", linehl = "", numhl = "" })
			vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DapStopped", linehl = "DapStoppedLine", numhl = "" })
		end,
	},
	-- Go adapter — depends on nvim-dap, loads when a Go file opens
	{
		"leoluz/nvim-dap-go",
		dependencies = { "mfussenegger/nvim-dap" },
		ft = "go",
		config = function()
			require("dap-go").setup({
				dap_configurations = {
					{
						type = "go",
						name = "Attach remote",
						mode = "remote",
						request = "attach",
					},
				},
				delve = {
					path = vim.fn.expand("~/go/bin/dlv"),
					initialize_timeout_sec = 20,
					port = "${port}",
					args = {},
					build_flags = {},
				},
			})
		end,
	},
}
