return {
    -- mermaid preview
	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		ft = { "markdown" },
		build = "cd app && npm install",
		keys = {
			{ "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", desc = "Toggle Mermaid/Markdown Preview" },
		},
	},
    
    -- plantuml renderer
	{
		"aklt/plantuml-syntax",
		ft = { "plantuml", "puml", "pu" },
	},
	{
		"weirongxu/plantuml-previewer.vim",
		dependencies = { "tyru/open-browser.vim", "aklt/plantuml-syntax" },
		ft = { "plantuml", "puml", "pu" },
		keys = {
			{ "<leader>pp", "<cmd>PlantumlOpen<cr>", desc = "Open PlantUML Live Preview" },
		},
	},
}

