-- Temporary debug script for Vue LSP configuration
-- Run with :luafile ~/.config/nvim-old/lua/vue_debug.lua

local project_root = vim.fn.expand("~/pets/nexus-monorepo/nexus-player-frontend")
local ts_lib = project_root .. "/node_modules/typescript/lib"

print("=== Vue LSP Debug Info ===")
print("Project root: " .. project_root)
print("TypeScript lib: " .. ts_lib)

local f = io.open(ts_lib .. "/tsserver.js", "r")
if f then
	f:close()
	print("✓ TypeScript SDK found")
else
	print("✗ TypeScript SDK NOT found")
end

print("\n=== Active LSP Clients ===")
local clients = vim.lsp.get_clients()
for _, client in ipairs(clients) do
	print(string.format("- %s (id: %d, root: %s)", client.name, client.id, client.config.root_dir or "none"))
end

print("\n=== Current Buffer Info ===")
local bufnr = vim.api.nvim_get_current_buf()
local fname = vim.api.nvim_buf_get_name(bufnr)
print("File: " .. fname)
print("Filetype: " .. vim.bo.filetype)

local buf_clients = vim.lsp.get_clients({ bufnr = bufnr })
print("\n=== Attached LSP Clients ===")
for _, client in ipairs(buf_clients) do
	print(string.format("- %s (id: %d)", client.name, client.id))
	if client.config.init_options then
		print("  Init options: " .. vim.inspect(client.config.init_options))
	end
end
