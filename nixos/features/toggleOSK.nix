{ self, inputs, ... }: {

	perSystem = { pkgs, lib, ... }: {
		packages.toggleOSK = pkgs.writeShellApplication {
			name = "toggleOSK";
			runtimeInputs = with pkgs; [ wvkbd jq libnotify ];
			text = ''
				#!/bin/sh
	
				enable_osk() {
					ORIENTATION="$(niri msg --json outputs | jq -r '.["eDP-1"].logical.transform')"
					if [ "$ORIENTATION" = "90" ] || [ "$ORIENTATION" = "270" ]; then
						"${lib.getExe pkgs.wvkbd}" -H 320 --alpha 180 >/dev/null 2>&1 &
					else
						"${lib.getExe pkgs.wvkbd}" -L 260 --alpha 180 >/dev/null 2>&1 &
					fi
				}

				case "$1" in
					toggle)
						if pgrep "wvkbd" > /dev/null; then
							pkill "wvkbd"
						else
							enable_osk
						fi
						;;
					reorient)
						if pgrep "wvkbd" > /dev/null; then
							pkill "wvkbd"
							enable_osk
						fi
						;;
				esac
			'';
		};
	};

}
