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

    services.xserver = {
		enable = true;
		displayManager.gdm.enable = true;
		desktopManager.deepin.enable = true; 
    };
}
