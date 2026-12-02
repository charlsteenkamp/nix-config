{ self, inputs, ... }: {

	flake.modules.firefox.main = { pkgs, ... }: {
		programs.firefox = {
			enable = true;
			policies = {
				DisableTelemetry = true;

				ExtensionSettings = let
					moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
				in {
					"uBlock0@raymondhill.net" = {
						install_url = moz "ublock-origin";
						installation_mode = "force_installed";
					};
				};
			};
		};
		
	};

	perSystem = { pkgs, ... }: {
		packages.firefox = inputs.wrappers.lib.wrapPackage {
			inherit pkgs;
			import = [
				self.modules.firefox.main
			];
		};
	};

}
