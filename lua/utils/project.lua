local M = {}

local project_cache = {}

M.is_vue_project = function()
	local cwd = vim.fn.getcwd()

	if project_cache[cwd] ~= nil then
		return project_cache[cwd]
	end

	local package_json = cwd .. "/package.json"
	if vim.fn.filereadable(package_json) == 0 then
		project_cache[cwd] = false
		return false
	end

	local file = io.open(package_json, "r")
	if not file then
		project_cache[cwd] = false
		return false
	end

	local content = file:read("*all")
	file:close()

	local is_vue = content:match('"vue"%s*:') ~= nil

	project_cache[cwd] = is_vue

	return is_vue
end

M.clear_cache = function()
	project_cache = {}
end

return M
