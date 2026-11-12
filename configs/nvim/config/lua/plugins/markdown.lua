return {
	{
		'MeanderingProgrammer/render-markdown.nvim',
		ft = { 'markdown' },
		dependencies = {
			'nvim-treesitter/nvim-treesitter',
			'echasnovski/mini.nvim',
		},
		---@module 'render-markdown'
		---@type render.md.UserConfig
		opts = {},
		keys = {
			{ '<leader>tm', '<cmd>RenderMarkdown toggle<CR>', ft = 'markdown', desc = 'Toggle Markdown rendering' },
		},
	},
	{
		'javelin-sh/pele.nvim',
		ft = { 'markdown' },
		build = 'npm ci',
		dependencies = { '3rd/image.nvim' },
		config = function()
			require('pele').setup {
				debounce = 300,
				width = 80,
				height = 24,
				filetypes = { 'markdown' },
				node = 'node',
			}
		end,
		keys = {
			{ '<leader>tM', '<cmd>PeleToggle<CR>', ft = 'markdown', desc = 'Toggle Mermaid previews' },
			{ '<leader>mr', '<cmd>PeleRender<CR>', ft = 'markdown', desc = 'Render Mermaid diagrams' },
		},
	},
}
