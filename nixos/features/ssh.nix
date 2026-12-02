{ self, inputs, config, ... }: {
	
	flake.nixosModules.ssh = { pkgs, ... }: {

		services.gnome.gcr-ssh-agent.enable = false;

		programs.ssh = {
			startAgent = true;

			extraConfig = ''
				Host github.com
					IdentityFile ~/.ssh/id_ed25519_github
					identitiesOnly yes
			'';
		};
	};

}
