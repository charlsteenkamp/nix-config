{ self, inputs, ...}: {

	flake.modules.nvim.main = { config, wlib, lib, pkgs, ... }: {
		options = {
			dynamicMode = lib.mkOption {
				type = lib.types.bool;
				default = false;
			};

			initLua = lib.mkOption {
				type = wlib.types.stringable;
				default = ./.;
			};

			dynamicInitLua = lib.mkOption {
				type = lib.types.either wlib.types.stringable lib.types.luaInline;
				default = lib.generators.mkLuaInline "vim.uv.os_homedir() .. '/.config/nixos/wrapped_programs/nvim'";
			};
		};

		config = {
			settings.config_directory = if config.dynamicMode then config.dynamicInitLua else config.initLua;

			runtimePkgs = [
				pkgs.wl-clipboard
			];

			specs.init = {
				data = null;
				before = ["MAIN_INIT"];
				config = "require('init')";
			};

			specs.plugins = {
				data = [
					pkgs.vimPlugins.lz-n
					pkgs.vimPlugins.nvim-lspconfig
					pkgs.vimPlugins.nvim-treesitter.withAllGrammars
					pkgs.vimPlugins.nvim-web-devicons
					pkgs.vimPlugins.blink-cmp
					pkgs.vimPlugins.tokyonight-nvim
					#pkgs.vimPlugins.nvim-lualine
				];
			};

			specs.lazyPlugins = {
				lazy = true;
				data = [
					pkgs.vimPlugins.mini-files
				];
			};
		};

	};

	perSystem = { pkgs, lib, self', ... }: {
		packages.nvim = inputs.wrapper-modules.wrappers.neovim.wrap {
			inherit pkgs;
			
			imports = [
				self.modules.nvim.main
				self.modules.nvim.nix
				self.modules.nvim.lua
				self.modules.nvim.qml
			];
		};
	};

}
