return {
	{
		"mason-org/mason.nvim",
		opts = {},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {
			ensure_installed = {
				"lua_ls",
				"pyright",
				"ts_ls",
				"omnisharp",
				"clangd",
			},
			automatic_enable = true,
		},
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"neovim/nvim-lspconfig",
		},
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls",
					"pyright",
					"ts_ls",
					"omnisharp",
					"clangd",
				},
				automatic_enable = true,
			})
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			vim.lsp.config("*", { capabilities = capabilities })
			vim.api.nvim_create_autocmd("LspAttacH", {
				callback = function(event)
					local o = { buffer = event.buf }
					vim.keymap.set("n", "K", vim.lsp.buf.hover, o)
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, o)
					vim.keymap.set("n", "gr", vim.lsp.buf.references, o)
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, o)
					vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, o)
				end,
			})
			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
		end,
	},
}
