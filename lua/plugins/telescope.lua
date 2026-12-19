return {
	{
		"nvim-telescope/telescope.nvim",
		keys = {
			-- Disable LazyVim's default <leader>fg (git_files)
			{ "<leader>fg", false },
			-- Register <leader>fg directly in keys so lazy.nvim loads Telescope and runs MultiGrep
			{
				"<leader>fg",
				function()
					require("config.multigrep").live_multigrep()
				end,
				desc = "Multi Grep (cwd)",
			},
		},
	},
}
