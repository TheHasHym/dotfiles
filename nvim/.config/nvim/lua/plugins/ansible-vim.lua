return {
	"pearofducks/ansible-vim",
	init = function()
		vim.g.ansible_name_highlight = "b"
		vim.g.ansible_attribute_highlight = "ba"
		vim.g.ansible_extra_keywords_highlight = 1
		vim.g.ansible_ftdetect_filename_regex = [[\v(playbook(_.*)?|site|main|local|requirements)\.ya?ml$]]
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "ansible",
			callback = function(args)
				vim.bo[args.buf].filetype = "yaml.ansible"
			end,
		})
	end,
}
