vim.lsp.config("tailwindcss", {
	filetypes = {
		"html",
		"css",
		"javascriptreact",
		"typescriptreact",
		-- "astro",
		"svelte",
		"vue",
	},
	root_markers = {
		"tailwind.config.js",
		"tailwind.config.cjs",
		"tailwind.config.mjs",
		"tailwind.config.ts",
	},
})

vim.lsp.config("html", {
	filetypes = {
		"html",
		"javascriptreact",
		"typescriptreact",
		"tsx",
		"svelte",
		"vue",
	},
})

vim.lsp.config("emmet_language_server", {
	filetypes = {
		"html",
		"css",
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
		"astro",
	},
})

vim.lsp.config("jsonls", {
	settings = {
		json = {
			schemas = require("schemastore").json.schemas(),
			validate = { enable = true },
		},
	},
})

vim.lsp.config("dartls", {
	cmd = {
		"dart",
		"language-server",
		"--protocol=lsp",
	},
	filetypes = { "dart" },
	root_markers = {
		"pubspec.yaml",
		".git",
	},
})
