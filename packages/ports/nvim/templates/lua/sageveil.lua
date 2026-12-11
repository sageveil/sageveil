local M = {}
local config = require("sageveil.config")
local palette = require("sageveil.palette")
local utilities = require("sageveil.utilities")

local function set_highlights()
	local bold = config.options.style.bold
	local italic = config.options.style.italic
	local transparent = config.options.style.transparent

	local highlights = {
		-- UI
		Normal = { fg = palette.white, bg = palette.black, transparent_bg = true },
		NormalNC = { bg = palette.black, transparent_bg = true },
		Conceal = { fg = palette.muted, bg = palette.black, transparent_bg = true },
		NormalFloat = { bg = palette.overlay, transparent_bg = true },
		FloatBorder = { fg = palette.border, bg = palette.overlay, transparent_bg = true },
		FloatTitle = { fg = palette.green_bright, bg = palette.overlay, bold = bold, transparent_bg = true },
		Cursor = { fg = palette.cursor_text, bg = palette.cursor },
		CursorLine = { bg = palette.surface },
		CursorLineNr = { fg = palette.muted, bold = bold },
		CursorColumn = { bg = palette.surface },
		LineNr = { fg = palette.dim },
		SignColumn = { bg = palette.black, fg = palette.dim, transparent_bg = true },
		VertSplit = { fg = palette.border },
		WinSeparator = { fg = palette.border },
		Pmenu = { fg = palette.white, bg = palette.overlay, transparent_bg = true },
		PmenuSel = { fg = palette.white, bg = palette.highlight, bold = bold },
		PmenuSbar = { bg = palette.overlay, transparent_bg = true },
		PmenuThumb = { bg = palette.border, transparent_bg = true },
		PmenuMatch = { fg = palette.green_bright, bold = bold },
		PmenuMatchSel = { fg = palette.green_bright, bold = bold },
		StatusLine = { fg = palette.white, bg = palette.surface, transparent_bg = true },
		StatusLineNC = { fg = palette.muted, bg = palette.surface, transparent_bg = true },
		TabLine = { fg = palette.muted, bg = palette.black, transparent_bg = true },
		TabLineSel = { fg = palette.green_bright, bg = palette.highlight, bold = bold },
		TabLineFill = { bg = palette.black, transparent_bg = true },
		Visual = { bg = palette.highlight },
		Search = { fg = palette.magenta_bright, bg = palette.highlight },
		CurSearch = { fg = palette.black, bg = palette.magenta_bright },
		IncSearch = { fg = palette.black, bg = palette.magenta_bright },
		MatchParen = { fg = palette.magenta_bright, bold = bold },
		Folded = { fg = palette.muted, bg = palette.black, italic = italic },
		FoldColumn = { fg = palette.muted, bg = palette.black },
		ColorColumn = { bg = palette.overlay },
		NonText = { fg = palette.dim },
		Whitespace = { fg = palette.dim },
		Directory = { fg = palette.green },
		ModeMsg = { fg = palette.dim },
		MoreMsg = { fg = palette.muted },
		Question = { fg = palette.white },
		QuickFixLine = { bg = palette.highlight },
		Title = { fg = palette.white },

		SpellBad = { undercurl = true, sp = palette.red },
		SpellCap = { undercurl = true, sp = palette.yellow },
		SpellLocal = { undercurl = true, sp = palette.cyan },
		SpellRare = { undercurl = true, sp = palette.magenta },

		Changed = { fg = palette.yellow },
		Added = { fg = palette.green },
		Removed = { fg = palette.red },

		-- Syntax
		Comment = { fg = palette.dim, italic = italic },
		Identifier = { fg = palette.white },
		Function = { fg = palette.green, bold = bold },
		Statement = { fg = palette.magenta },
		Conditional = { fg = palette.magenta, bold = bold },
		Repeat = { fg = palette.magenta },
		Label = { fg = palette.magenta },
		Operator = { fg = palette.white },
		Keyword = { fg = palette.magenta },
		Constant = { fg = palette.cyan },
		Exception = { fg = palette.red },
		Boolean = { fg = palette.cyan },
		Number = { fg = palette.cyan },
		Float = { fg = palette.cyan },
		String = { fg = palette.yellow },
		Character = { fg = palette.yellow },
		Type = { fg = palette.muted },
		StorageClass = { fg = palette.magenta },
		Structure = { fg = palette.muted },
		Typedef = { fg = palette.muted },
		Special = { fg = palette.green_bright },
		Delimiter = { fg = palette.white },
		SpecialComment = { fg = palette.green, italic = italic },
		Todo = { fg = palette.black, bg = palette.yellow, bold = bold },
		PreProc = { fg = palette.magenta },

		-- Diagnostics
		DiagnosticError = { fg = palette.red_bright },
		DiagnosticWarn = { fg = palette.yellow_bright },
		DiagnosticInfo = { fg = palette.cyan_bright },
		DiagnosticHint = { fg = palette.magenta },
		DiagnosticOK = { fg = palette.green },
		DiagnosticUnderlineError = { undercurl = true, sp = palette.red_bright },
		DiagnosticUnderlineWarn = { undercurl = true, sp = palette.yellow_bright },
		DiagnosticUnderlineInfo = { undercurl = true, sp = palette.cyan_bright },
		DiagnosticUnderlineHint = { undercurl = true, sp = palette.magenta },
		DiagnosticUnderlineOK = { undercurl = true, sp = palette.green },
		Error = { fg = palette.black, bg = palette.red, bold = bold },
		ErrorMsg = { fg = palette.red_bright },
		WarningMsg = { fg = palette.yellow_bright },

		-- Git
		DiffAdd = { bg = palette.green_bright, blend = 30 },
		DiffChange = { bg = palette.yellow, blend = 10 },
		DiffDelete = { bg = palette.red, blend = 20 },
		DiffText = { bg = palette.yellow, blend = 25 },
		diffAdded = { link = "DiffAdd" },
		diffChanged = { link = "DiffChange" },
		diffRemoved = { link = "DiffDelete" },

		-- Tree-sitter
		["@comment"] = { link = "Comment" },
		["@punctuation.delimiter"] = { link = "Delimiter" },
		["@punctuation.bracket"] = { fg = palette.dim },
		["@punctuation.special"] = { fg = palette.magenta_bright },
		["@keyword"] = { link = "Keyword" },
		["@keyword.function"] = { fg = palette.magenta_bright },
		["@keyword.return"] = { fg = palette.magenta_bright },
		["@function"] = { link = "Function" },
		["@function.call"] = { link = "Function" },
		["@type"] = { link = "Type" },
		["@type.builtin"] = { fg = palette.muted, italic = italic },
		["@constructor"] = { link = "Type" },
		["@module"] = { link = "Type" },
		["@string"] = { link = "String" },
		["@string.escape"] = { fg = palette.magenta_bright },
		["@string.regexp"] = { fg = palette.magenta_bright },
		["@string.special"] = { fg = palette.magenta_bright },
		["@number"] = { link = "Number" },
		["@boolean"] = { link = "Boolean" },
		["@variable"] = { fg = palette.white },
		["@variable.builtin"] = { fg = palette.magenta, italic = italic },
		["@constant"] = { fg = palette.cyan },
		["@constant.builtin"] = { fg = palette.cyan, italic = italic },
		["@tag"] = { fg = palette.green_bright },
		["@tag.attribute"] = { fg = palette.magenta_bright },
		["@tag.delimiter"] = { fg = palette.muted },
		["@attribute"] = { fg = palette.magenta_bright },
		["@markup.link"] = { fg = palette.green },
		["@markup.link.label"] = { fg = palette.green },
		["@markup.link.url"] = { fg = palette.dim, underline = true },
		["@markup.link.markdown_inline"] = { fg = palette.dim },
		["@markup.quote"] = { fg = palette.muted, italic = italic },
		["@markup.heading"] = { fg = palette.white, bold = bold },
		["@markup.heading.1"] = { fg = palette.green_bright, bold = bold },
		["@markup.heading.2"] = { fg = palette.yellow, bold = bold },
		["@markup.heading.3"] = { fg = palette.green, bold = bold },
		["@markup.heading.4"] = { fg = palette.cyan, bold = bold },
		["@markup.heading.5"] = { fg = palette.white, bold = bold },
		["@markup.heading.6"] = { fg = palette.muted, bold = bold },
		["@markup.raw"] = { fg = palette.green_bright },
		["@markup.raw.block"] = { fg = palette.white },

		-- LSP semantic
		["@lsp.type.parameter"] = { fg = palette.white },
		["@lsp.type.property"] = { fg = palette.white },
		["@lsp.type.namespace"] = { link = "Type" },
		["@lsp.mod.readonly"] = { italic = italic },
		["@lsp.typemod.variable.readonly"] = { italic = italic },
		LspReferenceText = { bg = palette.highlight },
		LspReferenceRead = { bg = palette.highlight },
		LspReferenceWrite = { bg = palette.highlight },
		LspSignatureActiveParameter = { fg = palette.yellow_bright, bold = bold },
		LspInlayHint = { fg = palette.dim, bg = palette.surface },
	}

	local plugin_highlight_loaders = {
		require("sageveil.plugins.telescope"),
		require("sageveil.plugins.blink"),
		require("sageveil.plugins.neotest"),
		require("sageveil.plugins.gitsigns"),
		require("sageveil.plugins.diffview"),
		require("sageveil.plugins.obsidian"),
		require("sageveil.plugins.render-markdown"),
		require("sageveil.plugins.mini"),
	}

	for _, loader in ipairs(plugin_highlight_loaders) do
		local plugin_highlights = loader({ bold = bold, italic = italic })
		if type(plugin_highlights) == "table" then
			for group, value in pairs(plugin_highlights) do
				highlights[group] = value
			end
		end
	end

	-- Terminal ANSI colors
	vim.g.terminal_color_0 = palette.black
	vim.g.terminal_color_1 = palette.red
	vim.g.terminal_color_2 = palette.green
	vim.g.terminal_color_3 = palette.yellow
	vim.g.terminal_color_4 = palette.blue
	vim.g.terminal_color_5 = palette.magenta
	vim.g.terminal_color_6 = palette.cyan
	vim.g.terminal_color_7 = palette.white
	vim.g.terminal_color_8 = palette.black_bright
	vim.g.terminal_color_9 = palette.red_bright
	vim.g.terminal_color_10 = palette.green_bright
	vim.g.terminal_color_11 = palette.yellow_bright
	vim.g.terminal_color_12 = palette.blue_bright
	vim.g.terminal_color_13 = palette.magenta_bright
	vim.g.terminal_color_14 = palette.cyan_bright
	vim.g.terminal_color_15 = palette.white_bright

	if type(config.options.overrides) == "table" then
		for hl_group, hl_opts in pairs(config.options.overrides) do
			local existing = highlights[hl_group] or {}
			while existing.link ~= nil do
				existing = highlights[existing.link] or {}
			end
			local parsed = vim.tbl_extend("force", {}, hl_opts)

			if hl_opts.fg ~= nil then
				parsed.fg = utilities.parse_color(hl_opts.fg) or hl_opts.fg
			end
			if hl_opts.bg ~= nil then
				parsed.bg = utilities.parse_color(hl_opts.bg) or hl_opts.bg
			end
			if hl_opts.sp ~= nil then
				parsed.sp = utilities.parse_color(hl_opts.sp) or hl_opts.sp
			end

			if (hl_opts.inherit == nil or hl_opts.inherit) and existing ~= nil then
				parsed.inherit = nil
				highlights[hl_group] = vim.tbl_extend("force", existing, parsed)
			else
				parsed.inherit = nil
				highlights[hl_group] = parsed
			end
		end
	end

	-- Apply highlights
	for group, hl in pairs(highlights) do
		if transparent and hl.transparent_bg then
			hl.bg = "NONE"
		elseif hl.blend ~= nil and (hl.blend >= 0 and hl.blend <= 100) and hl.bg ~= nil then
			hl.bg = utilities.blend(hl.bg, hl.blend_on or palette.black, hl.blend / 100)
		end
		hl.transparent_bg = nil

		vim.api.nvim_set_hl(0, group, hl)
	end
end

function M.colorscheme()
	vim.opt.termguicolors = true
	if vim.g.colors_name then
		vim.cmd("hi clear")
		vim.cmd("syntax reset")
	end
	vim.g.colors_name = "sageveil"

	set_highlights()
end

---@param options Options
function M.setup(options)
	config.extend_options(options or {})
end

return M
