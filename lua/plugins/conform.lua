return {
	{ -- Autoformat
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = "",
				desc = "[F]ormat buffer",
			},
		},
		opts = {
			notify_on_error = false,
			format_on_save = function(bufnr)
				local null_ls_filetypes = {
					javascript = true,
					javascriptreact = true,
					typescript = true,
					typescriptreact = true,
					vue = true,
					go = true,
					lua = true,
					json = true,
					yaml = true,
					html = true,
					css = true,
					scss = true,
					markdown = true,
				}

				local disable_filetypes = { c = true, cpp = true }

				if disable_filetypes[vim.bo[bufnr].filetype] or null_ls_filetypes[vim.bo[bufnr].filetype] then
					return nil
				else
					return {
						timeout_ms = 500,
						lsp_format = "fallback",
					}
				end
			end,
			formatters_by_ft = {
				-- Conform formatters disabled for filetypes handled by null-ls
				-- lua = { 'stylua' },
				-- python = { "isort", "black" },
			},
		},
	},
}
-- vim: ts=2 sts=2 sw=2 et
