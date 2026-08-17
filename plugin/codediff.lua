vim.pack.add({ "https://github.com/esmuellert/codediff.nvim" })

require("codediff").setup({
	highlights = {
		line_insert = "DiffAdd",
		line_delete = "DiffDelete",
	},
	diff = {
		layout = "side-by-side",
		filler_text = "╱",
		gutter_signs = true,
	},
	explorer = {
		position = "left",
		width = 40,
		line_stats = { enabled = true },
	},
})

vim.keymap.set("n", "<leader>dvv", ":CodeDiff<CR>", { desc = "[D]iff [V]iew" })
vim.keymap.set("n", "<leader>dvf", ":CodeDiff file HEAD<CR>", { desc = "[D]iff [V]iew [F]ile" })
vim.keymap.set("n", "<leader>dvs", ":CodeDiff --staged<CR>", { desc = "[D]iff [V]iew [S]taged" })
vim.keymap.set("n", "<leader>dvh", ":CodeDiff history %<CR>", { desc = "[D]iff [V]iew [H]istory" })
vim.keymap.set("n", "<leader>dvm", ":CodeDiff main...<CR>", { desc = "[D]iff [V]iew vs [M]ain" })
