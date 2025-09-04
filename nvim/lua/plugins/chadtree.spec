{
	"ms-jpq/chadtree",
	branch = 'chad',
	config = function()
		vim.keymap.set('n', '<leader>e', '<cmd>CHADopen<CR>')
		local chadtree_settings = {
			xdg = false,
			view = {
				width = 60
			},
			ignore = {
				name_exact = {"node_modules"}
			}
		}
		vim.api.nvim_set_var('chadtree_settings', chadtree_settings)
	end
},
