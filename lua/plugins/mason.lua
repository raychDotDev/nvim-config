return {
	{ 'neovim/nvim-lspconfig' },
	{ 'williamboman/mason-lspconfig.nvim' },
	{
		'williamboman/mason.nvim',
		opts = {},
		config = function()
			require("mason").setup();
			require('mason-lspconfig').setup {
				ensure_installed = {
					'lua_ls',
					'ts_ls',
					'denols',
					-- 'zls'
				},
			}
			-- vim.lsp.enable("zls")
			-- vim.lsp.enable("csharp-ls")
			-- vim.lsp.config["csharp-ls"] = {
			-- 	on_attach = on_attach,
			-- 	capabilities = capabilities,
			-- 	cmd = function(dispatchers, config)
			-- 		--- NOTE: csharp-ls is using rpc to communicate with editor, not stdout, so you need to write it in this way
			-- 		return vim.lsp.rpc.start({ 'csharp-ls', '--features', 'metadata-uris' }, dispatchers, {
			-- 			-- csharp-ls attempt to locate sln, slnx or csproj files from cwd, so set cwd to root directory.
			-- 			-- If cmd_cwd is provided, use it instead.
			-- 			cwd = config.cmd_cwd or config.root_dir,
			-- 			env = config.cmd_env,
			-- 			detached = config.detached,
			-- 		})
			-- 	end,
			-- 	flags = {
			-- 		--allow_incremental_sync = false,
			-- 	},
			-- }
			-- ....
			-- ....
			vim.lsp.enable("ols")
			vim.lsp.config["ols"] = {
				init_options = {
					checker_args = "-strict-style",
					-- collections = {
					-- 	{name = "shared", path}
					-- }
				}
			}
			vim.lsp.enable("denols");
			vim.lsp.config('denols', {
				on_attach = on_attach,
				root_markers = { "deno.json", "deno.jsonc" },
				cmd = {
					"deno", "lsp"
				}
			})

			vim.lsp.config('ts_ls', {
				on_attach = on_attach,
				root_markers = { "package.json" },
				single_file_support = false,
			})
			-- vim.lsp.enable('denols')
			-- vim.lsp.config['denols'] = {
			-- 	cmd = {
			-- 		"deno", "lsp"
			-- 	},
			-- 	filetypes = { "javascript", "javascriptreact", "javascript.jsx", "typescript", "typescriptreact", "typescript.tsx" },
			-- 	root_markers = { "deno.json", "deno.jsonc", ".git" },
			-- 	settings = {
			-- 		deno = {
			-- 			enable = true,
			-- 			suggest = {
			-- 				imports = {
			-- 					hosts = {
			-- 						["https://deno.land"] = true
			-- 					}
			-- 				}
			-- 			}
			-- 		}
			-- 	}
			-- }
			vim.g.markdown_fenced_languages = {
				"ts=typescript"
			}
			vim.lsp.enable('clangd')
			vim.lsp.config['clangd'] = {
				cmd = {
					'clangd',
					'--background-index',
					'--function-arg-placeholders=0',
					'--inlay-hints',
					-- '--completion-style=detailed',
				},
				filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
			}
		end,
	},
}
