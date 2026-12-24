return {
	'olimorris/codecompanion.nvim',
	dependencies = {
		'nvim-lua/plenary.nvim',
		'nvim-treesitter/nvim-treesitter',
	},
	opts = {
		display = {
			chat = {
				window = {
					layout = 'vertical',
					position = 'right',
					width = 0.3,
					full_height = true,
				},
			},
		},

		adapters = {
			http = {
				ollama = function()
					return require('codecompanion.adapters').extend('ollama', {
						env = {
							url = 'http://localhost:11434',
						},
						schema = {
							model = { default = 'glm-5.3-flash:cloud' },
							think = { default = false }
						},
					})
				end,
			},
		},

		interactions = {
			chat = {
				adapter = 'ollama',
				tools = {
					opts = {
						approval_mode = 'auto',
						permissions = {
							always_deny = {
								'**/.env',
								'**/*.pem',
								'~/.ssh/**',
								'~/.aws/**',
							},
						},
					},

					['run_command'] = {
						opts = {
							judge = false,
							permissions = {
								always_allow = {
									'cd',
									'ls',
									'pwd',
									'cat',
									'head',
									'tail',
									'wc',
									'grep',
									'git',
									'cargo check',
									'cargo test',
									'cargo clippy',
								},
								always_confirm = {
									'git commit',
									'git push',
								},
								always_deny = {
									'rm -rf *',
								},
							},
						},
					},
				},
			},

			inline = {
				adapter = 'ollama',
			},

			background = {
				gates = {
					judge = {
						adapter = {
							name = 'ollama',
							model = 'kimi-k3.1:cloud',
						},
					},
				},
			},
		},
	},

	keys = {
		{
			'<leader>ai',
			'<cmd>CodeCompanionChat Toggle<cr>',
			desc = 'AI chat',
		},
	},
}
