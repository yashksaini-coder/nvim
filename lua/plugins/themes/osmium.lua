return {
	{
		"IroncladDev/osmium",
		config = function()
			require("osmium").setup({
				transparent_bg = false,
				show_end_of_buffer = false,
			})
		end,
	},
}
