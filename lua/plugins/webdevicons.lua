-- File-type / language icons: the single icon source for barbar, telescope,
-- lualine and snacks. mini.icons used to sit alongside it serving the mini
-- family, which meant two icon sets resolving the same request differently.
return {
	"nvim-tree/nvim-web-devicons",
	lazy = true,
	opts = {
		color_icons = true,
		default = true,
		strict = true,
	},
}
