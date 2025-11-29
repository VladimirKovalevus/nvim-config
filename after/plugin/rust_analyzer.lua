-- Rust Analyzer configuration override
-- This file overrides the default rust_analyzer settings

-- Get capabilities from blink.cmp
local capabilities = require("blink.cmp").get_lsp_capabilities()

-- Configure rust_analyzer using vim.lsp.config (nvim 0.11+)
vim.lsp.config("rust_analyzer", {
	cmd = { "rust-analyzer" },
	filetypes = { "rust" },
	root_markers = { "Cargo.toml", "rust-project.json" },
	capabilities = capabilities,
	settings = {
		["rust-analyzer"] = {
			cargo = {
				allFeatures = true,
				},
			checkOnSave = true,
			check = {
				allFeatures = true,
				command = "clippy",
				},
			procMacro = {
				enable = true,
			},
			diagnostics = {
				enable = true,
				experimental = {
					enable = true,
				},
			},
		},
	},
})

-- Enable rust_analyzer
vim.lsp.enable("rust_analyzer")
