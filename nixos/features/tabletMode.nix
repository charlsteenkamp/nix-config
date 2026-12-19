{ self, inputs, ... }: {

	flake.nixosModules.tabletMode = { config, lib, pkgs, ... }: {
		hardware.sensor.iio.enable = true;
		boot.kernelModules = [ "amd_sfh" "hid-sensor-hub" "hid-sensor-accel-3d" ];
		environment.systemPackages = [ pkgs.iio-sensor-proxy ];

		systemd.user.services.tabletMode = {
			description = "Service for applying rotations and appearance changes";
			after = [ "graphical-session.target" ];
			wantedBy = [ "graphical-session.target" ];
			partOf = [ "graphical-session.target" ];

			serviceConfig = let
				tabletModeExe = lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.tabletMode;
			in {
				Type = "simple";
				ExecStart = "${tabletModeExe}";
				Restart = "on-failure";
				RestartSec = "3s";
			};
		};
	};

	perSystem = { pkgs, lib, ... }: {
		packages.tabletMode = let
			selfpkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
		in pkgs.writeShellApplication {
			name = "tabletMode";
			runtimeInputs = [
				pkgs.wvkbd
				pkgs.iio-sensor-proxy
				pkgs.procps
				selfpkgs.niri
				selfpkgs.noctalia
			];
			text = let 
				niriExe = lib.getExe selfpkgs.niri;
				noctaliaExe = lib.getExe selfpkgs.noctalia;
				toggleOSKExe = lib.getExe selfpkgs.toggleOSK;
			in ''
				#!/bin/sh

				MODE=normal # can be normal, right/left (side up), or tablet
				PREV_MODE=$MODE

				NOCTALIA_NORMAL_BAR_THICKNESS=$(${noctaliaExe} msg config-get bar.widgets.thickness)
				NOCTALIA_NORMAL_BAR_SCALE=$(${noctaliaExe} msg config-get bar.widgets.scale)

				NOCTALIA_TABLET_BAR_THICKNESS=45
				NOCTALIA_TABLET_BAR_SCALE=1.4

				{ monitor-sensor 2>/dev/null & } | while read -r LINE; do
					case "$LINE" in
						*"Tilt changed: vertical"*|*"Accelerometer orientation changed: normal"*)
							MODE=normal	;;
						*"Tilt changed: tilted-down"*|*"Tilt changed: face-down"*)
							MODE=tablet ;;
						*"Accelerometer orientation changed: left-up"*)
							MODE=left ;;
						*"Accelerometer orientation changed: right-up"*)
							MODE=right ;;
						*)
							continue ;;
					esac

					if [ "$MODE" != "$PREV_MODE" ]; then
						PREV_MODE="$MODE"

						if [ "$MODE" = "normal" ]; then
							# Restore orientation and noctalia bar size

							${niriExe} msg output eDP-1 transform normal
							${noctaliaExe} msg config-set bar.widgets.thickness "$NOCTALIA_NORMAL_BAR_THICKNESS"
							${noctaliaExe} msg config-set bar.widgets.scale "$NOCTALIA_NORMAL_BAR_SCALE"
						else
							# Enlarge noctalia bar

							${noctaliaExe} msg config-set bar.widgets.thickness "$NOCTALIA_TABLET_BAR_THICKNESS"
							${noctaliaExe} msg config-set bar.widgets.scale "$NOCTALIA_TABLET_BAR_SCALE"

							# Reorient
							
							if [ "$MODE" = "left" ]; then
								${niriExe} msg output eDP-1 transform 90
							elif [ "$MODE" = "right" ]; then
								${niriExe} msg output eDP-1 transform 270
							fi
						fi

						${toggleOSKExe} reorient
					fi
				done
			'';
		};
	};

}
