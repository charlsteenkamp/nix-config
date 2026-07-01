{ self, inputs, ... }: {
	
	flake.nixosModules.vivobookConfiguration = { config, pkgs, ... }: {
		imports = [
			self.nixosModules.vivobookHardware
			self.nixosModules.niri
		];

		# Bootloader.
		boot.loader.grub.enable = true;
		boot.loader.grub.device = "/dev/sda";
		boot.loader.grub.useOSProber = true;

		networking.hostName = "nixos"; # Define your hostname.
		# networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

		# Configure network proxy if necessary
		# networking.proxy.default = "http://user:password@proxy:port/";
		# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

		# Enable networking
		networking.networkmanager.enable = true;

		# Set your time zone.
		time.timeZone = "Africa/Johannesburg";

		# Select internationalisation properties.
		i18n.defaultLocale = "en_ZA.UTF-8";

		# Enable Wayland
		services.displayManager.sddm = {
			enable = true;
			wayland.enable = true;
			theme = "sddm-astronaut";
		};

		services.xserver.enable = true;
		hardware.graphics.enable = true;

		services.desktopManager.gnome.enable = true;

		virtualisation.virtualbox.guest.enable = true;

		# Enable CUPS to print documents.
		services.printing.enable = true;

		# Enable sound with pipewire.
		services.pulseaudio.enable = false;
		security.rtkit.enable = true;
		services.pipewire = {
			enable = true;
			alsa.enable = true;
			alsa.support32Bit = true;
			pulse.enable = true;
			# If you want to use JACK applications, uncomment this
			#jack.enable = true;

			# use the example session manager (no others are packaged yet so this is enabled by default,
			# no need to redefine it in your config for now)
			#media-session.enable = true;
		};

		# Enable touchpad support (enabled default in most desktopManager).
		# services.xserver.libinput.enable = true;

		# Define a user account. Don't forget to set a password with ‘passwd’.
		users.users."charl" = {
			isNormalUser = true;
			description = "Charl";
			extraGroups = [ "networkmanager" "wheel" ];
			packages = with pkgs; [
			#  thunderbird
			];
		};

		# Install firefox.
		programs.firefox.enable = true;
		#programs.kitty.enable = true;

		# Allow unfree packages
		nixpkgs.config.allowUnfree = true;

		xdg.portal = {
			enable = true;
			extraPortals = [ pkgs.xdg-desktop-portal-gtk ]; 
		};

		environment.systemPackages = with pkgs; [
			git
			vim
			wget
			xdg-desktop-portal-gtk			
			sddm-astronaut
			kitty
			alacritty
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

		nix.settings.experimental-features = [ "nix-command" "flakes" ];

		system.stateVersion = "26.05";
	};

}
