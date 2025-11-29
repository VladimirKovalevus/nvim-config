-- Cargo.toml dependency management
return {
	"saecki/crates.nvim",
	event = { "BufRead Cargo.toml" },
	tag = "stable",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local crates = require("crates")
		crates.setup({
			completion = {
				crates = {
					enabled = true,
				},
			},
			lsp = {
				enabled = true,
				actions = true,
				completion = true,
				hover = true,
			},
		})

		-- Keymaps for Cargo.toml files
		vim.api.nvim_create_autocmd("BufRead", {
			pattern = "Cargo.toml",
			callback = function()
				local bufnr = vim.api.nvim_get_current_buf()
				local opts = { buffer = bufnr, silent = true }

				-- Show crate info
				vim.keymap.set("n", "K", crates.show_popup, opts)

				-- Update crate
				vim.keymap.set(
					"n",
					"<leader>cu",
					crates.update_crate,
					vim.tbl_extend("force", opts, { desc = "Update crate" })
				)
				vim.keymap.set(
					"v",
					"<leader>cu",
					crates.update_crates,
					vim.tbl_extend("force", opts, { desc = "Update crates" })
				)

				-- Upgrade crate
				vim.keymap.set(
					"n",
					"<leader>cU",
					crates.upgrade_crate,
					vim.tbl_extend("force", opts, { desc = "Upgrade crate" })
				)
				vim.keymap.set(
					"v",
					"<leader>cU",
					crates.upgrade_crates,
					vim.tbl_extend("force", opts, { desc = "Upgrade crates" })
				)

				-- Open documentation
				vim.keymap.set(
					"n",
					"<leader>cd",
					crates.open_documentation,
					vim.tbl_extend("force", opts, { desc = "Open crate documentation" })
				)

				-- Open homepage
				vim.keymap.set(
					"n",
					"<leader>ch",
					crates.open_homepage,
					vim.tbl_extend("force", opts, { desc = "Open crate homepage" })
				)

				-- Show versions
				vim.keymap.set(
					"n",
					"<leader>cv",
					crates.show_versions_popup,
					vim.tbl_extend("force", opts, { desc = "Show crate versions" })
				)

				-- Show features
				vim.keymap.set(
					"n",
					"<leader>cf",
					crates.show_features_popup,
					vim.tbl_extend("force", opts, { desc = "Show crate features" })
				)
			end,
		})
	end,
}
