-- Highlights TODO/FIXME/HACK/NOTE/PERF/WARN and makes them searchable.
-- ]t/[t jump between them; the two list keys mirror the existing split between
-- <leader>f* (list) and <leader>x* (trouble).
-- <leader>ft was TodoTelescope; snacks.picker ships no todo_comments source,
-- so it is the plugin's own quickfix lister now -- no third-party dependency.
return {
	"folke/todo-comments.nvim",
	event = { "BufReadPost", "BufNewFile" },
	dependencies = { "nvim-lua/plenary.nvim" },
	opts = {},
	keys = {
		{
			"]t",
			function()
				require("todo-comments").jump_next()
			end,
			desc = "Next todo comment",
		},
		{
			"[t",
			function()
				require("todo-comments").jump_prev()
			end,
			desc = "Prev todo comment",
		},
		{ "<leader>ft", "<cmd>TodoQuickFix<cr>", desc = "Todo comments (quickfix)" },
		{ "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "Todo comments (Trouble)" },
	},
}
