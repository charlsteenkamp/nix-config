{ self, inputs, ... }: {

	flake.nixosModules.desktop = { pkgs, ... }: let
		selfpkgs = self.packages."${pkgs.system}";
	in {
		imports = [
			self.nixosModules.syncthing
			self.nixosModules.tabletMode
		];

		environment.systemPackages = [
			selfpkgs.alacritty
			selfpkgs.nvim
			selfpkgs.noctalia

			pkgs.adwaita-icon-theme

			pkgs.xournalpp
			pkgs.obsidian
			pkgs.papers

			inputs.spotifast.packages.${pkgs.stdenv.hostPlatform.system}.default

			pkgs.pywalfox-native
		];

		programs.niri = {
			enable = true;
			package = selfpkgs.niri;
		};

		programs.neovim = {
			enable = true;
			package = selfpkgs.nvim;
		};

		programs.nix-ld.enable = true;

		fonts.packages = with pkgs; [
			nerd-fonts.jetbrains-mono
			ubuntu-sans
			corefonts
			unifont
		];

		fonts.fontconfig.defaultFonts = {
			serif = [ "Ubuntu Sans" ];
			sansSerif = [ "Ubuntu Sans" ];
			monospace = [ "JetBrainsMono Nerd Font" ];
		};
	};

}
