{ self, inputs, ... }: {

	flake.nixosModules.vivobookPreservation = { ... }: {
		imports = [
			inputs.preservation.nixosModules.default			
		];

		preservation = {
			enable = true;

			preserveAt."/persistent" = {
				directories = [
					"/etc/nixos"
					"/etc/NetworkManager/system-connections"
					"/var/lib/bluetooth"
					"/var/log"
					"/var/lib/systemd/timers"
					{
						directory = "/var/lib/nixos";
						inInitrd = true;
					}
				];

				files = [
					{
						file = "/etc/machine-id";
						inInitrd = true;
						how = "symlink";
						configureParent = true;
					}
					{
						file = "/var/lib/sops-nix/key.txt";
						inInitrd = true;
						how = "symlink";
						configureParent = true;
					}
				];

				users.charl = {
					directories = [
						".cache/nix"
						".ssh"
						".mozilla"
						".config/mozilla/firefox"
						".nixos-config"
						".syncthing"
						".config/xournalpp"
						".local/state/noctalia"
						".config/spotifast"
						".local/state/spotifast"
						".local/share/keyrings"
						".obsidian"
						"Sync"
					];
			 
					files = [
			 
					];
				};

			};
		};
	};

}
