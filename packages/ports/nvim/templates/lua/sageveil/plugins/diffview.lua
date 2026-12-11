local palette = require("sageveil.palette")

---@param opts? PluginOptions
return function(opts)
	_ = opts

	return {
		DiffviewNormal = { link = "Normal" },
		DiffviewCursorLine = { bg = palette.surface },
		DiffviewVertSplit = { fg = palette.border },
		DiffviewSignColumn = { fg = palette.dim, bg = palette.black, transparent_bg = true },
		DiffviewNonText = { fg = palette.dim },
		DiffviewEndOfBuffer = { fg = palette.black },

		DiffviewFilePanelTitle = { fg = palette.green_bright, bold = 1 },
		DiffviewFilePanelCounter = { fg = palette.cyan },
		DiffviewFilePanelRootPath = { fg = palette.muted },
		DiffviewFilePanelPath = { fg = palette.muted },
		DiffviewFilePanelFileName = { fg = palette.white },
		DiffviewFolderName = { fg = palette.green },
		DiffviewFolderSign = { fg = palette.green },
		DiffviewFilePanelInsertions = { fg = palette.green },
		DiffviewFilePanelDeletions = { fg = palette.red },
		DiffviewFilePanelConflicts = { fg = palette.magenta },

		DiffviewStatusAdded = { fg = palette.green },
		DiffviewStatusUntracked = { fg = palette.green_bright },
		DiffviewStatusModified = { fg = palette.yellow },
		DiffviewStatusRenamed = { fg = palette.cyan },
		DiffviewStatusCopied = { fg = palette.cyan },
		DiffviewStatusTypeChange = { fg = palette.magenta },
		DiffviewStatusDeleted = { fg = palette.red },
		DiffviewStatusUnmerged = { fg = palette.magenta },
		DiffviewStatusUnknown = { fg = palette.muted },
		DiffviewStatusBroken = { fg = palette.red_bright },
		DiffviewStatusIgnored = { fg = palette.dim },
	}
end
