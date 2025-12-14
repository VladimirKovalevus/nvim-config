return {
	"nvimtools/none-ls.nvim",
	dependencies = {
		"nvimtools/none-ls-extras.nvim",
	},
	config = function()
		local null_ls = require("null-ls")
		null_ls.setup({
			timeout = 3000, -- Reduced from 10000ms to 3000ms
			debounce = 200, -- Add debounce to reduce excessive calls
			sources = {
				null_ls.builtins.formatting.stylua,
				-- OPTIMIZED: Use gofmt instead of goimports/golines for better performance
				-- gofmt is much faster and is built into Go
				null_ls.builtins.formatting.gofmt,
				-- COMMENTED OUT: golines is very slow, disable for performance
				-- null_ls.builtins.formatting.golines,
				-- COMMENTED OUT: goimports can be slow on large projects
				-- Uncomment if you need import management
				-- null_ls.builtins.formatting.goimports,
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
				if client.supports_method("textDocument/formatting") then
					vim.api.nvim_create_autocmd("BufWritePre", {
						buffer = bufnr,
						callback = function()
							vim.lsp.buf.format({
								bufnr = bufnr,
								timeout_ms = 1000, -- Quick timeout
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
