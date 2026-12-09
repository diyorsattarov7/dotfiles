-- plugins/lsp.lua
local cmp_nvim_lsp = require("cmp_nvim_lsp")
local capabilities = cmp_nvim_lsp.default_capabilities()

local is_macos = vim.fn.has("mac") == 1

local servers = { "ts_ls", "cssls", "somesass_ls", "lua_ls" }

if is_macos then
	table.insert(servers, "clangd")
end

require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = servers,
})

vim.lsp.config("*", { capabilities = capabilities })

vim.lsp.config.lua_ls = {
	filetypes = { "lua" },
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				library = {},
				checkThirdParty = false,
				ignoreDir = {
					".git",
					"node_modules",
					".meta",
					"build",
					"target",
				},
				maxPreload = 500,
				preloadFileSize = 50,
				useGitIgnore = true,
			},
			telemetry = { enable = false },
		},
	},
}

vim.lsp.config.cssls = {
	filetypes = { "css", "scss", "less" },
	settings = {
		scss = { validate = true },
		css = { validate = true },
	},
}

vim.lsp.config.somesass_ls = {
	filetypes = { "sass", "scss", "less", "css" },
	settings = {
		somesass = {
			includePaths = {},
			suggestFromUseOnly = false,
		},
	},
}

vim.lsp.config.ts_ls = {
	filetypes = {
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
	},
}

vim.lsp.config.clangd = {
	cmd = { is_macos and "clangd" or "/usr/bin/clangd" },
	filetypes = { "c", "cpp" },
	on_attach = function(client, bufnr)
		if client.server_capabilities.documentFormattingProvider then
			vim.api.nvim_create_autocmd("BufWritePre", {
				buffer = bufnr,
				callback = function()
					vim.lsp.buf.format({ async = false })
				end,
			})
		end
	end,
}

vim.lsp.config.sourcekit = {
	capabilities = {
		workspace = {
			didChangeWatchedFiles = {
				dynamicRegistration = true,
			},
		},
	},
	filetypes = { "swift", "m", "mm" },
}

vim.lsp.enable({ "ts_ls", "clangd", "cssls", "somesass_ls", "lua_ls" })

if is_macos then
	vim.lsp.enable("sourcekit")
end

vim.diagnostic.config({
	virtual_text = {
		prefix = "●",
		spacing = 2,
	},
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
})
