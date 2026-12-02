{ self, inputs, config, ... }: {
	
	flake.nixosModules.sops = { pkgs, ... }: let
		secretsPath = builtins.toString inputs.my-secrets;
	in {
		imports = [
			inputs.sops-nix.nixosModules.sops
		];

		sops = {
			defaultSopsFile = "${secretsPath}/secrets.yaml";
			validateSopsFiles = false;

			age = {
				keyFile = "/var/lib/sops-nix/key.txt";
				generateKey = true;
			};

			secrets = {
				charl-password = {};
			};
		};
	};

}
