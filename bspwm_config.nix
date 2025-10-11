{ config, lib, pkgs, ... }:
let
	# Get a list of all .nix files in the nix_configs directory
	nix_config_files = builtins.filter (p: lib.strings.hasSuffix ".nix" p)
									(builtins.attrNames (builtins.readDir ./nix_configs));

	# Map the filenames to full paths
	config_paths = builtins.map (name: ./nix_configs + "/${name}") nix_config_files;
in
{
    imports = [ ./hardware-configuration.nix ] ++ config_paths;

	environment.systemPackages = with pkgs; [
		feh
		picom
		rofi
	];

	services.xserver = {
		enable = true;
		displayManager = {
			lightdm.enable = true;
			sessionCommands = ''
				find '/home/nixos/Pictures/Backgrounds/landscape/' -type f | shuf -n 1 | xargs feh --bg-fill
				pwsh /home/nixos/.sysinfo.ps1 &
				pwsh /home/nixos/.brightness_controller.ps1 &
				xterm -fullscreen -e nvim &
				easyeffects &
			'';
		};
		windowManager.bspwm.enable = true;
	};
}
