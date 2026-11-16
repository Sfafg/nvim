return {
	"nvim-telescope/telescope.nvim",
	tag = "0.1.8",
	dependencies = { "nvim-lua/plenary.nvim" },
	keys = {
		{
			"<leader>sf",
			function()
				require("telescope.builtin").find_files()
			end,
			desc = "Telescope find files",
		},
		{
			"<leader>st",
			function()
				require("telescope.builtin").live_grep()
			end,
			desc = "Telescope find phrase",
		},
	},
	config = function()
		require("telescope").setup({
			defaults = {
				file_ignore_patterns = {
					"node_modules",
					"%.git/",
					".build/",
					"%build/",
					"%.lock",
					"%.jpg",
					"%.png",
					"__pycache__",
					"%.o",
					"%.out",

					-- LaTeX auxiliary files
					"%.aux",
					"%.bbl",
					"%.bcf",
					"%.blg",
					"%.fdb_latexmk",
					"%.fls",
					"%.idx",
					"%.ilg",
					"%.ind",
					"%.lof",
					"%.log",
					"%.lot",
					"%.nav",
					"%.nlo",
					"%.out",
					"%.snm",
					"%.synctex%.gz",
					"%.toc",
					"%.vrb",
					"%.xdv",

					-- Bibliography and glossaries
					"%.run%.xml",
					"%.acn",
					"%.acr",
					"%.alg",
					"%.glg",
					"%.glo",
					"%.gls",
					"%.ist",

					-- Build directories
					"_minted-",
					"%.latexmkrc",

					-- Other
					"%.pdf",
					"%.synctex",
				},
			},
		})
	end,
}
