{ self, inputs, ... }: {

	flake.nixosModules.niri = { pkgs, lib, ... }: {
		programs.niri = {
			enable = true;
			package = self.packages.${pkgs.stdenv.hostPlatform.system}.niri;
		};		
	};

	perSystem = { pkgs, lib, self', ... }: {
		packages.niri = inputs.wrapper-modules.wrappers.niri.wrap {
			inherit pkgs;
			settings = {
				spawn-at-startup = [
					(lib.getExe self'.packages.noctalia-shell)
				];

				xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

				input.keyboard.xkb.layout = "us";
				
				layout.gaps = 5;

				binds = {
					"Super+Space".spawn-sh = "${lib.getExe self'.packages.noctalia-shell} ipc call launcher toggle";
					"Super+Return".spawn-sh = lib.getExe pkgs.alacritty;
					"Super+Q".close-window = {};
				};
			};
		};
	};

}
