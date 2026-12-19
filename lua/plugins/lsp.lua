return {
	-- 1. Autocomplete Engine
	{
		"saghen/blink.cmp",
		version = "1.*",
		opts = {
			keymap = { preset = "default" }, -- <C-y> to accept, <C-n>/<C-p> to navigate
			sources = {
				default = { "lsp", "path", "buffer" },
			},
		},
	},

	-- 2. LSP Configuration & Keymaps
	{
		"neovim/nvim-lspconfig",
		dependencies = { "saghen/blink.cmp" },
		config = function()
			-- Pass blink.cmp completion capabilities to the LSP
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			-- Enable BasedPyright (change to "pyright" if you installed standard pyright)
			vim.lsp.config("basedpyright", {
				capabilities = capabilities,
			})
			vim.lsp.enable("basedpyright")

			-- Map Go-to-Definition and other LSP shortcuts when an LSP attaches
			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local opts = { buffer = args.buf }
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
					vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
				end,
			})
		end,
	},
}
