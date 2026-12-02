return {
	"mini.files",
	lazy = true,

	after = function()
		require("mini.files").setup({
			windows = {
				preview = true,
				max_number = 3
			},
			mappings = {
				mark_goto = '`'
			}
		})
	end,

	keys = {
		{
			"<leader>e",
			function()
				if not MiniFiles.close() then
					MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
				end
			end,
			desc = "Open mini.files cwd"
		},
	}
}
