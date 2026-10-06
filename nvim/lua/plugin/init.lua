-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- Load plugins
require("lazy").setup({
	{ import = "plugin.oil" },
	{ import = "plugin.colorscheme" },
	{ import = "plugin.treesitter" },
	{ import = "plugin.telescope" },
	{ import = "plugin.lsp" },
	{ import = "plugin.completion" },
	{ import = "plugin.windsurf" },
	{ import = "plugin.formatting" },
	{ import = "plugin.gitsigns" },
	{ import = "plugin.linting" },
	{ import = "plugin.lazygit" },
	{ import = "plugin.autopairs" },
	{ import = "plugin.autotag" },
	{ import = "plugin.surround" },
	{ import = "plugin.window-picker" },
	{ import = "plugin.kitty-navigation" },
	{ import = "plugin.org" },
	{ import = "plugin.smear-cursor" },
	{ import = "plugin.http-client" },
	{ import = "plugin.bufferline" },
	{ import = "plugin.leap" },
})
