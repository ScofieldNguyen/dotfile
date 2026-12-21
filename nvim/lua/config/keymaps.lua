local keymap = vim.keymap

-- Set leader key
vim.g.mapleader = " "

-- General
keymap.set("n", "<leader>w", ":w<CR>", { desc = "Save file" })

-- Save with Ctrl+S
keymap.set("n", "<C-s>", ":w<CR>", { desc = "Save file" })
keymap.set("i", "<C-s>", "<Esc>:w<CR>a", { desc = "Save file" })
keymap.set("v", "<C-s>", "<Esc>:w<CR>gv", { desc = "Save file" })

-- Oil
keymap.set("n", "-", "<cmd>lua require('oil').open()<cr>", { desc = "Open Oil" })

-- Telescope
keymap.set("n", "<C-p>", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
keymap.set("n", "<leader>sf", "<cmd>Telescope live_grep<cr>", { desc = "Live grep" })
keymap.set("n", "<C-e>", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
keymap.set("n", "<leader>sh", "<cmd>Telescope help_tags<cr>", { desc = "Help tags" })
keymap.set("n", "<leader>sk", "<cmd>Telescope keymaps<cr>", { desc = "Search keymaps" })
keymap.set("n", "<leader>ss", "<cmd>Telescope lsp_document_symbols<cr>", { desc = "Document symbols" })
keymap.set("n", "<leader>sS", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", { desc = "Workspace symbols" })

-- LSP
keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })
keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover documentation" })
keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code actions" })
keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename" })
keymap.set("n", "gr", vim.lsp.buf.references, { desc = "References" })

-- Formatting
keymap.set("n", "<leader>uf", function()
	vim.g.disable_autoformat = not vim.g.disable_autoformat
	if vim.g.disable_autoformat then
		print("Format on save: OFF")
	else
		print("Format on save: ON")
	end
end, { desc = "Toggle format on save" })

-- Format selection
keymap.set("v", "<leader>fm", function()
	require("conform").format({
		lsp_fallback = true,
		async = false,
		timeout_ms = 1000,
	})
end, { desc = "Format selection" })

-- Linting
keymap.set("n", "<leader>ul", function()
	vim.g.disable_lint = not vim.g.disable_lint
	if vim.g.disable_lint then
		print("Linting: OFF")
	else
		print("Linting: ON")
	end
end, { desc = "Toggle linting" })

-- Diagnostics
keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostics" })
keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
keymap.set("n", "<leader>xd", function()
	vim.diagnostic.setqflist()
	vim.cmd("copen")
end, { desc = "Diagnostics to quickfix" })
keymap.set("n", "<leader>sd", "<cmd>Telescope diagnostics<cr>", { desc = "Search diagnostics" })

-- Terminal
keymap.set("n", "<C-c>", "<cmd>lua _claude_toggle()<cr>", { desc = "Toggle Claude terminal" })
keymap.set("t", "<C-c>", "<cmd>lua _claude_toggle()<cr>", { desc = "Toggle Claude terminal" })
keymap.set("n", "<C-t>", "<cmd>lua _float_toggle()<cr>", { desc = "Toggle floating terminal" })
keymap.set("t", "<C-t>", "<cmd>lua _float_toggle()<cr>", { desc = "Toggle floating terminal" })

-- Comments (handled by Comment.nvim plugin)
-- gcc - toggle comment line
-- gbc - toggle block comment
-- gc - toggle comment (operator mode, e.g., gc2j to comment 2 lines down)
-- gb - toggle block comment (operator mode)
-- gcA - add comment at end of line
-- gco - add comment below line
-- gcO - add comment above line

-- Org
keymap.set("n", "<leader>os", "<cmd>Telescope orgmode search_headings<cr>", { desc = "Search org headings" })

-- Git
keymap.set("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "LazyGit" })
keymap.set("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<cr>", { desc = "Preview git hunk" })
keymap.set("n", "<leader>gr", "<cmd>Gitsigns reset_hunk<cr>", { desc = "Reset git hunk" })
keymap.set("v", "<leader>gr", "<cmd>Gitsigns reset_hunk<cr>", { desc = "Reset git hunk" })
keymap.set("n", "<leader>gb", "<cmd>Gitsigns blame_line<cr>", { desc = "Git blame line" })
keymap.set("n", "<leader>gd", "<cmd>Gitsigns diffthis<cr>", { desc = "Git diff" })
keymap.set("n", "]c", "<cmd>Gitsigns next_hunk<cr>", { desc = "Next git hunk" })
keymap.set("n", "[c", "<cmd>Gitsigns prev_hunk<cr>", { desc = "Previous git hunk" })

-- Bufferline
keymap.set("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Previous buffer" })
keymap.set("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
keymap.set("n", "<leader>x", "<cmd>bd<cr>", { desc = "Close buffer", nowait = true })
keymap.set("n", "<leader>X", "<cmd>BufferLineCloseOthers<cr>", { desc = "Close other buffers" })

-- paste without losing content
vim.keymap.set("x", "p", '"_dP', { noremap = true, silent = true })

-- Center screen on search jumps
keymap.set("n", "n", "nzz", { desc = "Next search result (centered)" })
keymap.set("n", "N", "Nzz", { desc = "Previous search result (centered)" })

-- DAP (debugger)
keymap.set("n", "<leader>db", "<cmd>lua require('dap').toggle_breakpoint()<cr>", { desc = "Toggle breakpoint" })
keymap.set(
	"n",
	"<leader>dB",
	"<cmd>lua require('dap').set_breakpoint(vim.fn.input('Condition: '))<cr>",
	{ desc = "Conditional breakpoint" }
)
keymap.set("n", "<leader>dc", "<cmd>lua require('dap').continue()<cr>", { desc = "Continue" })
keymap.set("n", "<leader>ds", "<cmd>lua require('dap').step_over()<cr>", { desc = "Step over" })
keymap.set("n", "<leader>di", "<cmd>lua require('dap').step_into()<cr>", { desc = "Step into" })
keymap.set("n", "<leader>do", "<cmd>lua require('dap').step_out()<cr>", { desc = "Step out" })
keymap.set("n", "<leader>dr", "<cmd>lua require('dap').repl.open()<cr>", { desc = "Open REPL" })
keymap.set("n", "<leader>dt", "<cmd>lua require('dap').terminate()<cr>", { desc = "Terminate" })
keymap.set("n", "<leader>du", "<cmd>lua require('dapui').toggle()<cr>", { desc = "Toggle DAP UI" })
-- Go-specific: run test under cursor / run last test
keymap.set("n", "<leader>dgt", "<cmd>lua require('dap-go').debug_test()<cr>", { desc = "Debug Go test" })
keymap.set("n", "<leader>dgl", "<cmd>lua require('dap-go').debug_last_test()<cr>", { desc = "Debug last Go test" })
