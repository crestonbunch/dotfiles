vim.bo.expandtab = true
vim.bo.shiftwidth = 2
vim.bo.softtabstop = 2
vim.bo.tabstop = 2
vim.bo.commentstring = "-- %s"

local stats = vim.uv.fs_stat(vim.api.nvim_buf_get_name(0))
if not stats or stats.size <= 100 * 1024 then
	-- Keep plain editing available before the local parser is installed.
	if vim.treesitter.language.add("fletch") then
		vim.treesitter.start()
	end
end
