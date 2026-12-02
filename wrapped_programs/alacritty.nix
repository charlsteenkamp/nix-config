{ self, inputs, ... }: {

	flake.modules.alacritty.main = { config, lib, pkgs, ... }: {
		settings = {
			font = {
				size = 11.5;
				normal = {
					family = "JetBrainsMono Nerd Font";
					style = "Regular";
				};
			};
			window.opacity = 0.7;
		};
	};

	perSystem = { pkgs, lib, self', ... }: {
		packages.alacritty = inputs.wrapper-modules.wrappers.alacritty.wrap {
			inherit pkgs;
			imports = [ self.modules.alacritty.main ];
		};
	};

}
