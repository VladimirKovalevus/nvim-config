local utils = require("utils.project")

if utils.is_vue_project() then
	vim.notify("VUE PROJECT")
	local vue_language_server_path = vim.fn.stdpath("data")
		.. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

	local tsserver_filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" }
	local vue_plugin = {
		name = "@vue/typescript-plugin",
		location = vue_language_server_path,
		languages = { "vue" },
		configNamespace = "typescript",
	}
	local vtsls_config = {
		settings = {
			vtsls = {
				experimental = {
					completion = {
						enableServerSideFuzzyMatch = true,
					},
				},
				tsserver = {
					globalPlugins = {
						vue_plugin,
					},
				},
			},
			typescript = {
				preferences = {
					importModuleSpecifier = "non-relative",
				},
				tsserver = {
					maxTsServerMemory = 8192,
				},
			},
			javascript = {
				preferences = {
					importModuleSpecifier = "non-relative",
				},
			},
		},
		filetypes = tsserver_filetypes,
	}
	local vue_ls_config = {}
	vim.lsp.config("vtsls", vtsls_config)
	vim.lsp.config("vue_ls", vue_ls_config)
	vim.lsp.enable({ "vtsls", "vue_ls" })
end
