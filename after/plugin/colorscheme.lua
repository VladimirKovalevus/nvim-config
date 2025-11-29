function Colors(color)
	color = color or "kanagawa-wave"
	vim.cmd.colorscheme(color)
	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
	vim.api.nvim_set_hl(0, "NotifyBackground", { bg = "#ffffff" })
	vim.api.nvim_set_hl(0, "LspProgress", { bg = "#ffffff" })
	vim.api.nvim_set_hl(0, "LspProgressTitle", { bg = "#ffffff" })
	vim.api.nvim_set_hl(0, "LspProgressMessage", { bg = "#ffffff" })
end

Colors()
