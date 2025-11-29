return {
	"nvimtools/none-ls.nvim",
	dependencies = {
		"nvimtools/none-ls-extras.nvim",
	},
	config = function()
		local null_ls = require("null-ls")
		null_ls.setup({
			timeout = 10000,
			sources = {
				null_ls.builtins.formatting.stylua,
				null_ls.builtins.formatting.goimports,
				null_ls.builtins.formatting.golines,
				null_ls.builtins.formatting.prettier.with({
					extra_args = { "--single-quote" },
					filetypes = {
						"javascript",
						"javascriptreact",
						"typescript",
						"typescriptreact",
						"vue",
						"json",
						"yaml",
						"html",
						"css",
						"scss",
						"markdown",
					},
				}),
				-- COMMENTED OUT: ESLint diagnostics disabled to reduce CPU load
				-- Uncomment below to restore ESLint
				-- eslint.with({
				-- 	condition = function(utils)
				-- 		return utils.root_has_file({
				-- 			".eslintrc.js",
				-- 			".eslintrc.cjs",
				-- 			".eslintrc.yaml",
				-- 			".eslintrc.yml",
				-- 			".eslintrc.json",
				-- 			"eslint.config.js",
				-- 		})
				-- 	end,
				-- }),
			},
			on_attach = function(client, bufnr)
				-- Format on save using null-ls
				if client.supports_method("textDocument/formatting") then
					vim.api.nvim_create_autocmd("BufWritePre", {
						buffer = bufnr,
						callback = function()
							vim.lsp.buf.format({
								bufnr = bufnr,
								filter = function(c)
									return c.name == "null-ls"
								end,
							})
						end,
					})
				end
			end,
		})

		-- <leader>gf format: prefer null-ls, fallback to LSP
		vim.keymap.set("n", "<leader>gf", function()
			vim.lsp.buf.format({
				filter = function(client)
					-- Prefer null-ls
					if client.name == "null-ls" then
						return true
					end
					-- Fallback to other LSP if null-ls is not available
					local null_ls_client = vim.lsp.get_clients({ name = "null-ls" })[1]
					return null_ls_client == nil
				end,
			})
		end, { desc = "Format buffer" })
	end,
}
