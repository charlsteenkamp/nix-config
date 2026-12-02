{ self, inputs, ... }: {

	flake.modules.nvim.nix = { pkgs, ... }: {
		runtimePkgs = [
			pkgs.nixd
			pkgs.alejandra
		];

		specs.nix = {
			data = [ pkgs.vimPlugins.nvim-lspconfig ];
			config = #lua 
				''
					vim.lsp.config("nixd", {
						cmd = { "nixd" },
						settings = {
							nixd = {
								nixpkgs = {
									expr = "import <nixpkgs> {}",
								},
								formatting = {
									command = { "alejandra" },
								},
							},
						},
					});
					vim.lsp.enable("nixd");				
				'';
		};
	};

	flake.modules.nvim.lua = { pkgs, ... }: {
		runtimePkgs = [
			pkgs.lua-language-server
		];

		specs.lua-language-server = {
			data = [
				pkgs.vimPlugins.nvim-lspconfig
				pkgs.vimPlugins.blink-cmp
			];
			config = ''vim.lsp.enable('lua_ls')'';
		};
	};

	flake.modules.nvim.qml = { pkgs, ... }: {
		runtimePkgs = [
			pkgs.kdePackages.qtdeclarative			
		];

		specs.qml-language-server = {
			data = [
				pkgs.vimPlugins.nvim-lspconfig
				pkgs.vimPlugins.blink-cmp
			];
			config = ''
				vim.lsp.config("qmlls", {
					cmd = { "qmlls", "-E" },
				})
				vim.lsp.enable("qmlls")
			'';
		};
	};

}
