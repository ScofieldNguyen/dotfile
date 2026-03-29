local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- Clipboard
opt.clipboard = "unnamedplus"

-- Appearance
opt.termguicolors = true
opt.signcolumn = "yes"

-- Diagnostics (this is for display the error text in the buffer)
-- vim.diagnostic.config({
-- 	virtual_text = {
-- 		prefix = "●",
-- 		spacing = 4,
-- 	},
-- 	signs = true,
-- 	underline = true,
-- 	update_in_insert = false,
-- 	severity_sort = true,
-- 	float = {
-- 		border = "rounded",
-- 		source = "always",
-- 		header = "",
-- 		prefix = "",
-- 	},
-- })
