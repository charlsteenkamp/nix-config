{ self, inputs, ... }: {
	
	flake.nixosModules.vivobookConfiguration = { config, pkgs, ... }: {
		imports = [
			self.nixosModules.vivobookHardware
			self.nixosModules.desktop
			self.nixosModules.sops
			self.nixosModules.ssh
			inputs.luciole.nixosModules.default
		];

		networking = {
			hostName = "nixos";
			networkmanager.enable = true;
		};

		time.timeZone = "Africa/Johannesburg";
		i18n.defaultLocale = "en_ZA.UTF-8";

		boot.loader.systemd-boot.enable = true;
		boot.loader.efi.canTouchEfiVariables = true;

		services.displayManager.ly = {
			enable = true;
			x11Support = false;

			settings = {
				tty = 2;
				animate = true;
				animation = "matrix";
				bigclock = "en";
				clock = "%c";
			};
		};

		boot.initrd.kernelModules = [ "amdgpu" ];

		hardware.graphics.enable = true;
		hardware.graphics.enable32Bit = true;

		hardware.bluetooth.enable = true;

		boot.kernelPackages = pkgs.linuxPackages_latest;

		services.upower.enable = true;
		services.power-profiles-daemon.enable = true;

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
			extraGroups = [ "networkmanager" "wheel" ];
		};

		programs.firefox.enable = true;
		programs.luciole.enable = true;
		services.gvfs.enable = true;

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
