return {
	"tokyonight.nvim",
	lazy = false,

	before = function()
		require("tokyonight.colors").setup({
			transparent = true,
			terminal_colors = false,
			styles = {
				comments = { italic = true },
				sidebars = "transparent",
				floats = "transparent"
			},
		});
	end,
};
