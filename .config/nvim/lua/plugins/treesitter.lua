return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "main",
	build = ":TSUpdate",
	init = function()
		vim.api.nvim_create_autocmd("User", {
			group = vim.api.nvim_create_augroup("RocTreesitter", { clear = true }),
			pattern = "TSUpdate",
			callback = function()
				-- The bundled parser predates the current Roc syntax.
				require("nvim-treesitter.parsers").roc = {
					install_info = {
						url = "https://github.com/faldor20/tree-sitter-roc",
						revision = "7f9ae855ba7819c5d9279853691fd072e233226b",
						queries = "queries-generated/neovim/queries",
					},
				}
			end,
		})
		vim.api.nvim_create_autocmd("User", {
			group = vim.api.nvim_create_augroup("FletchTreesitter", { clear = true }),
			pattern = "TSUpdate",
			callback = function()
				-- Build the private parser from its local checkout.
				require("nvim-treesitter.parsers").fletch = {
					install_info = { path = vim.fn.expand("~/Projects/treesitter"), queries = "queries" },
				}
			end,
		})
	end,
	dependencies = {
		{
			url = "https://somegit.dev/vikingowl/tree-sitter-rune.git",
			name = "tree-sitter-rune",
			init = function(plugin)
				vim.api.nvim_create_autocmd("User", {
					group = vim.api.nvim_create_augroup("RuneTreesitter", { clear = true }),
					pattern = "TSUpdate",
					callback = function()
						-- Use the checkout because the installer assumes GitHub-style archives.
						require("nvim-treesitter.parsers").rune = {
							install_info = { path = plugin.dir, queries = "queries" },
						}
					end,
				})
			end,
		},
	},
	opts = {
		ensure_installed = {
			"bash",
			"clojure",
			"csv",
			"diff",
			"elm",
			"git_rebase",
			"gitcommit",
			"gitignore",
			"go",
			"groovy",
			"haskell",
			"helm",
			"http",
			"hurl",
			"java",
			"javascript",
			"jq",
			"kotlin",
			"latex",
			"lua",
			"markdown",
			"markdown_inline",
			"proto",
			"python",
			"rust",
			"svelte",
			"textproto",
			"toml",
			"tsv",
			"tsx",
			"typescript",
			"vim",
			"vimdoc",
			"yaml",
		},
		highlight = {
			enable = true,
			disable = function(lang, buf)
				local max_filesize = 100 * 1024 -- 100 KB
				local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
				if ok and stats and stats.size > max_filesize then
					return true
				end
			end,
		},
		indent = {
			enable = true,
		},
	},
}
