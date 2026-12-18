return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	lazy = false,
	opts = function(_, opts)
		opts.options = opts.options or {}
		opts.options.disabled_filetypes = {
			statusline = { "codecompanion", "codecompanion_input", "neo-tree", "opencode", "opencode_output" },
			winbar = { "opencode", "opencode_output" },
		}

		opts.options.component_separators = ""
		opts.options.section_separators = ""

		-- 確保 sections 和 lualine_c 存在
		opts.sections = opts.sections or {}
		opts.sections.lualine_c = opts.sections.lualine_c or {}
		local trouble = require("trouble")
		local symbols = trouble.statusline({
			mode = "lsp_document_symbols",
			groups = {},
			title = false,
			filter = { range = true },
			format = "{kind_icon}{symbol.name:Normal}",
			-- The following line is needed to fix the background color
			-- Set it to the lualine section you want to use
			hl_group = "lualine_c_normal",
		})
		table.insert(opts.sections.lualine_c, {
			"filename",
			path = 1, -- 顯示相對於目前工作目錄的完整路徑
			shorting_target = 0, -- 不自動縮短路徑
			symbols = {
				modified = " ●",
				readonly = " 🔒",
				unnamed = "[No Name]",
				newfile = "[New]",
			},
		})
		table.insert(opts.sections.lualine_c, {
			symbols.get,
			cond = symbols.has,
		})

		return opts
	end,
}
