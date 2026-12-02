{ self, inputs, ... }: {

	flake.nixosModules.desktop = { pkgs, ... }: let
		selfpkgs = self.packages."${pkgs.system}";
	in {
		imports = [
			self.nixosModules.syncthing
		];

		environment.systemPackages = [
			#selfpkgs.quickshell
			selfpkgs.alacritty
			selfpkgs.nvim
			selfpkgs.noctalia-shell
			#selfpkgs.wpaperd
			#selfpkgs.serpantinum

			pkgs.adwaita-icon-theme

			#inputs.serpantium.packages.${pkgs.stdenv.hostPlatform.system}.default
			#inputs.serpantium.packages.${pkgs.stdenv.hostPlatform.system}.ski
		];

		programs.niri = {
			enable = true;
			package = selfpkgs.niri;
		};

		programs.neovim = {
			enable = true;
			package = selfpkgs.nvim;
		};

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
