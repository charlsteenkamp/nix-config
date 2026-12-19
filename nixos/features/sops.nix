{ self, inputs, config, ... }: {
	
	flake.nixosModules.sops = { pkgs, ... }: let
		secretsPath = builtins.toString inputs.my-secrets;
	in {
		imports = [
			inputs.sops-nix.nixosModules.sops
		];

		environment.systemPackages = [ pkgs.sops ];

		sops = {
			defaultSopsFile = "${secretsPath}/secrets.yaml";
			validateSopsFiles = false;

			age = {
				keyFile = "/persistent/var/lib/sops-nix/keys.txt";
				generateKey = true;
			};

			secrets = {
				charl-password = {};
			};
		};
	};

}
