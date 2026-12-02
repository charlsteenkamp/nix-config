{ self, inputs, ... }: {
	
	flake.nixosModules.vivobookConfiguration = { config, pkgs, ... }: {
		imports = [
			self.nixosModules.vivobookHardware
			self.nixosModules.desktop
			self.nixosModules.sops
			self.nixosModules.ssh
		];

		boot.loader.grub.enable = true;
		boot.loader.grub.device = "/dev/sda";
		boot.loader.grub.useOSProber = true;

		networking = {
			hostName = "nixos";
			networkmanager.enable = true;
		};

		time.timeZone = "Africa/Johannesburg";
		i18n.defaultLocale = "en_ZA.UTF-8";

		services.displayManager.sddm = {
			enable = true;
			wayland.enable = true;
			theme = "sddm-astronaut";
		};

		services.xserver.enable = true;
		services.xserver.videoDrivers = [ "amdgpu" ];
		boot.initrd.kernelModules = [ "amdgpu" ];

		hardware.graphics.enable = true;
		hardware.graphics.enable32Bit = true;

		virtualisation.virtualbox.guest.enable = true;

		services.pulseaudio.enable = false;
		security.rtkit.enable = true;
		services.pipewire = {
			enable = true;
			alsa.enable = true;
			alsa.support32Bit = true;
			pulse.enable = true;
		};

		sops.secrets.charl-password.neededForUsers = true;
		users.mutableUsers = false;

		users.users."charl" = {
			isNormalUser = true;
			hashedPasswordFile = config.sops.secrets.charl-password.path;
			description = "Charl";
			extraGroups = [ "networkmanager" "wheel" ];
		};

		programs.firefox.enable = true;

		xdg.portal = {
			enable = true;
			extraPortals = with pkgs; [
				xdg-desktop-portal-gtk
			]; 
			config.common = {
				"org.freedesktop.impl.portal.Settings" = [ "gtk" ];
			};
		};

		environment.systemPackages = with pkgs; [
			git
			wget
			xdg-desktop-portal-gtk			
			sddm-astronaut
			sops
		];

		programs.git = {
			enable = true;
			config = {
				user = {
					name = "charl";
					email = "charlsteenkamp1@gmail.com";
				};
			};
		};

		nixpkgs.config.allowUnfree = true;
		nix.settings.experimental-features = [ "nix-command" "flakes" ];

		system.stateVersion = "26.05";
	};

}
