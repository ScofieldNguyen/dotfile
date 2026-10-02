-- Sync nvim colors from kitty's current-theme.conf (written by `kitten themes`)
local M = {}

local conf = vim.fn.expand("~/.config/kitty/current-theme.conf")
local last_mtime

local function parse()
	local c = {}
	local f = io.open(conf)
	if not f then
		return nil
	end
	for line in f:lines() do
		local k, v = line:match("^(%S+)%s+(#%x%x%x%x%x%x)")
		if k then
			c[k] = v
		end
	end
	f:close()
	return c
end

local function rgb(h)
	return tonumber(h:sub(2, 3), 16), tonumber(h:sub(4, 5), 16), tonumber(h:sub(6, 7), 16)
end

local function mix(a, b, t)
	local ar, ag, ab = rgb(a)
	local br, bg, bb = rgb(b)
	return string.format(
		"#%02x%02x%02x",
		ar + (br - ar) * t,
		ag + (bg - ag) * t,
		ab + (bb - ab) * t
	)
end

function M.sync(force)
	local stat = vim.uv.fs_stat(conf)
	if not stat or (not force and last_mtime == stat.mtime.sec) then
		return
	end
	local c = parse()
	if not c or not c.background or not c.foreground then
		return
	end
	last_mtime = stat.mtime.sec
	local bg, fg = c.background, c.foreground
	require("mini.base16").setup({
		palette = {
			base00 = bg,
			base01 = mix(bg, fg, 0.08),
			base02 = mix(bg, fg, 0.2),
			base03 = c.color8 or mix(bg, fg, 0.4),
			base04 = mix(bg, fg, 0.6),
			base05 = fg,
			base06 = mix(bg, fg, 0.85),
			base07 = c.color15 or fg,
			base08 = c.color1,
			base09 = mix(c.color1, c.color3, 0.5),
			base0A = c.color3,
			base0B = c.color2,
			base0C = c.color6,
			base0D = c.color4,
			base0E = c.color5,
			base0F = c.color9 or c.color1,
		},
	})
	-- re-apply transparent-background overrides from config.autocmds
	vim.api.nvim_exec_autocmds("ColorScheme", {})
end

function M.setup()
	vim.api.nvim_create_user_command("ThemeSync", function()
		M.sync(true)
	end, { desc = "Sync nvim colors from kitty theme" })
	vim.api.nvim_create_autocmd({ "FocusGained", "VimEnter" }, {
		callback = function()
			M.sync()
		end,
	})
end

return M
