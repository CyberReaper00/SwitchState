{ config, lib, pkgs, ... }:

{
    imports =
	[   # Include the results of the hardware scan.
	    ./hardware-configuration.nix
	    ./nix_configs/env_settings.nix
	    ./nix_configs/user_settings.nix
	];

	environment.systemPackages = with pkgs; [
		rofi
		nvim
	];

	services.xserver = {
		enable = true;
		displayManager = {
			lightdm.enable = true;
			sessionCommands = ''
				xterm &
			'';
		};
		windowManager.twm.enable = true;
	};
}
