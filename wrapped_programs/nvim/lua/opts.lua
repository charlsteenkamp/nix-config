local g = vim.g;
local o = vim.opt;

o.relativenumber = true;
o.wrap = false;
o.tabstop = 2;
o.shiftwidth = 2;

g.mapleader = " ";

vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = function()
		local groups = {
			"Normal", "NormalNC", "NonText", "SignColumn", "LineNr", "CursorLine", "CursorLineNr",
			"NormalFloat", "FloatBorder", "Pmenu", "PmenuSel", "PmenuSbar", "PmenuThumb",
			"WinSeparator", "VertSplit", "StatusLine", "StatusLineNC", "TabLine", "TabLineFill",
			"TabLineSel", "Folded", "FoldColumn", "MsgArea"
		};

		-- Apply transparency to all groups
		for _, group in ipairs(groups) do
			vim.api.nvim_set_hl(0, group, { bg = "none" });
		end
	end,
});

vim.cmd.colorscheme("tokyonight");
