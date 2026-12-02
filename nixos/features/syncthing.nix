{ self, ... }: {

	flake.nixosModules.syncthing = { pkgs, ... }: {

		imports = [
			self.nixosModules.sops
		];

		services.syncthing = {
			enable = true;
			user = "charl";
			dataDir = "/home/charl";
			configDir = "/home/charl/.config/syncthing";
			openDefaultPorts = true;
			settings = {
				gui = {
					user = "charl";
				};
				devices = {
					"Phone" = { id = "GTZFRT6-657TX3E-TBVQGPH-5CHYJY5-NHDERA7-5PJSJP3-PAV5DUU-PQQAZQP"; };
				};
				folders = {
					"Sync" = {
						path = "/home/charl/Sync";
						devices = [ "Phone" ];
						ignorePerms = "true";
					};
				};
			};
		};
	};

}
