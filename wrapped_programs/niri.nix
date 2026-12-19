{ self, inputs, pkgs, ... }: {

	flake.wrappersModules.niri = { config, lib, pkgs, ... }: {
		settings = let
			noctaliaExe = lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.noctalia;
			toggleOSKExe = lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.toggleOSK;
		in {
			spawn-at-startup = [
				"${noctaliaExe}"
			];

			xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

			gestures = {
				show-touch-points = "gestures";

				touchscreen-swipe = {
					fingers = 3;

					tap.maximize-column = {};
					tap-more.spawn-sh = "${noctaliaExe} msg panel-toggle launcher";

					swipe-more-down.close-window = {};
					swipe-more-up.fullscreen-window = {};

					swipe-more-left.set-column-width = "-5%";
					swipe-more-right.set-column-width = "+5%";

					hold = {
						left.move-column-left = {};
						right.move-column-right = {};
						up.move-window-to-workspace-up = {};
						down.move-window-to-workspace-down = {};
					};
				};

				touchscreen-edge-swipe = {
					top.toggle-overview = {};
					left.focus-column-left = {};
					right.focus-column-right = {};
					bottom.spawn-sh = "${toggleOSKExe} toggle";
				};
			};

			input = {
				keyboard = {
					xkb.layout = "us";
					repeat-rate = 50;
					repeat-delay = 300;
				};
				tablet = {
					map-to-output = "eDP-1";
				};
				touch = {
					map-to-output = "eDP-1";										
				};
			};

			layer-rules = [
				{
					matches = [ { namespace = "^noctalia-backdrop"; } ];
					place-within-backdrop = true;
				}
				{
					matches = [ { namespace = "^wvkbd$"; } ];
					background-effect = {
						blur = true;
						xray = false;
					};
				}
			];
			
			layout = {
				gaps = 6;
			};

			blur = {
				passes = 5;
				offset = 3.0;
				noise = 0.03;
				saturation = 1.5;
			};

			window-rules = [
				{
					geometry-corner-radius = 16;
					clip-to-geometry = true;
					opacity = 0.85;
					background-effect.blur = true;
					background-effect.xray = true;
					focus-ring.off = {};
					shadow = {
						on = {};
						softness = 40;
						spread = 5;
						draw-behind-window = false;
					};
				}
				{
					matches = [ { app-id = "Alacritty"; } ];
					opacity = 1.0;
				}
			];
			
			prefer-no-csd = true;

			workspaces = let
				settings = { layout.gaps = 6; };
			in {
				"w1" = settings;
				"w2" = settings;
				"w3" = settings;
				"w4" = settings;
				"w5" = settings;
				"w6" = settings;
				"w7" = settings;
				"w8" = settings;
				"w9" = settings;
			};

			binds = {
				"Super+Space".spawn-sh = "${noctaliaExe} msg panel-toggle launcher";
				"Super+Return".spawn-sh = "alacritty";

				"Alt+Tab".spawn-sh = "${noctaliaExe} msg window-switcher hold";
				"Alt+Shift+Tab".spawn-sh = "${noctaliaExe} msg window-switcher hold reverse";

				"XF86AudioRaiseVolume".spawn-sh = "${noctaliaExe} msg volume-up";
				"XF86AudioLowerVolume".spawn-sh = "${noctaliaExe} msg volume-down";
				"XF86AudioMute".spawn-sh = "${noctaliaExe} msg volume-mute";

				"XF86MonBrightnessDown".spawn-sh = "${noctaliaExe} msg brightness-down";
				"XF86MonBrightnessUp".spawn-sh = "${noctaliaExe} msg brightness-up";

				"Super+T".spawn-sh = "niri msg action toggle-window-rule-opacity";

				"Super+Q".close-window = {};
				"Super+F".maximize-column = {};
				"Super+Shift+F".toggle-window-floating = {};

				"Super+H".focus-column-left = {};
				"Super+L".focus-column-right = {};
				"Super+K".focus-window-up = {};
				"Super+J".focus-window-down = {};

				"Super+Shift+H".move-column-left = {};
				"Super+Shift+L".move-column-right = {};
				"Super+Shift+K".move-window-up = {};
				"Super+Shift+J".move-window-down = {};

				"Super+Ctrl+Comma".consume-window-into-column = {};
				"Super+Ctrl+Period".expel-window-from-column = {};

				"Mod+1".focus-workspace = "w0";
				"Mod+2".focus-workspace = "w1";
				"Mod+3".focus-workspace = "w2";
				"Mod+4".focus-workspace = "w3";
				"Mod+5".focus-workspace = "w4";
				"Mod+6".focus-workspace = "w5";
				"Mod+7".focus-workspace = "w6";
				"Mod+8".focus-workspace = "w7";
				"Mod+9".focus-workspace = "w8";
				"Mod+0".focus-workspace = "w9";

				"Mod+Shift+1".move-column-to-workspace = "w0";
				"Mod+Shift+2".move-column-to-workspace = "w1";
				"Mod+Shift+3".move-column-to-workspace = "w2";
				"Mod+Shift+4".move-column-to-workspace = "w3";
				"Mod+Shift+5".move-column-to-workspace = "w4";
				"Mod+Shift+6".move-column-to-workspace = "w5";
				"Mod+Shift+7".move-column-to-workspace = "w6";
				"Mod+Shift+8".move-column-to-workspace = "w7";
				"Mod+Shift+9".move-column-to-workspace = "w8";
				"Mod+Shift+0".move-column-to-workspace = "w9";

				"Mod+Ctrl+H".set-column-width = "-5%";
				"Mod+Ctrl+L".set-column-width = "+5%";
				"Mod+Ctrl+K".set-window-height = "+5%";
				"Mod+Ctrl+J".set-window-height = "-5%";

				"Mod+WheelScrollDown".focus-column-left = {};
				"Mod+WheelScrollUp".focus-column-right = {};
				"Mod+Shift+WheelScrollDown".focus-workspace-down = {};
				"Mod+Shift+WheelScrollUp".focus-workspace-up = {};
			};
		};
	};

	perSystem = { pkgs, lib, self', ... }: let
		niri-tablet-repo = pkgs.fetchFromGitHub {
			owner = "GGEZUS";
			repo = "niri-tablet";
			rev = "v26.04.20";
			hash = "sha256-9/lU9xTk739oZkehUBVOlS3NH4eAyxow3og1LWpGkOU=";
		};
		niri-tablet-pkg = pkgs.niri.overrideAttrs (previousAttr: {
			postPatch = (previousAttr.postPatch or "") + ''
				echo "Applying GGEZUS niri-tablet patches..."
				# Shell globbing automatically applies 0001, 0002, etc. in numerical order
				for patch_file in ${niri-tablet-repo}/pkg/*.patch; do
					echo "Applying $patch_file"
					patch -Np1 < "$patch_file"
				done
			'';
		});
	in {
		packages.niri = inputs.wrapper-modules.wrappers.niri.wrap {
			pkgs = pkgs // { niri = niri-tablet-pkg; };

			imports = [ self.wrappersModules.niri ];
		};
	};

}
