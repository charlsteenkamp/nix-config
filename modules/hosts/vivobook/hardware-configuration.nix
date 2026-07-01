{ self, inputs, ... }: {
	
	flake.nixosModules.vivobookHardware = { config, lib, pkgs, modulesPath, ... }: {
		imports = [ ];

		boot.initrd.availableKernelModules = [ "ata_piix" "ohci_pci" "ehci_pci" "ahci" "sd_mod" "sr_mod" ];
		boot.initrd.kernelModules = [ ];
		boot.kernelModules = [ ];
		boot.extraModulePackages = [ ];

		fileSystems."/" =
			{ device = "/dev/disk/by-uuid/4bf9a33e-13b2-464d-b59a-5979480e0e31";
				fsType = "ext4";
			};

		swapDevices = [ ];

		nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
		virtualisation.virtualbox.guest.enable = true;
	};

}
