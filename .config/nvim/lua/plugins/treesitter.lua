vim.env.SDKROOT = "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk"

vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
})

local languages = {
	"bash",
	"go",
	"gomod",
	"gosum",
	"lua",
	"luadoc",
	"markdown",
	"markdown_inline",
	"terraform",
	"vim",
	"vimdoc",
	"yaml",
}

local installed = require("nvim-treesitter.config").get_installed()
local treesitter = require("nvim-treesitter")

treesitter.setup({
	install_dir = vim.fn.stdpath("data") .. "/site",
})

local to_install = vim.tbl_filter(function(lang)
	return not vim.tbl_contains(installed, lang)
end, languages)
if #to_install > 0 then
	treesitter.install(to_install)
end

-- Enable Tree-sitter highlighting for buffers with an installed parser
vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		pcall(vim.treesitter.start, ev.buf)
	end,
})

vim.api.nvim_create_autocmd("PackChanged", {
	desc = "update treesitter parsers after plugin updates",
	group = vim.api.nvim_create_augroup("nvim_treesitter_update", { clear = true }),
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
			vim.cmd("TSUpdate")
		end
	end,
})

-- Add OpenTofu support
vim.filetype.add({
	extension = {
		tofu = "terraform",
	},
})
