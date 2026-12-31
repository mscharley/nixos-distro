{ lib, pkgs, ... }:
{
	imports = [
		../../roles/baseline/shared.nix
		../../roles/baseline/nixos.nix
	];

	# Use LTS kernel by default
	boot.kernelPackages = lib.mkOverride 900 pkgs.linuxPackages;

	# NetworkManager turns this on, but servers have no modem.
	networking.modemmanager.enable = lib.mkOverride 900 false;

	# Set your time zone.
	time.timeZone = "Etc/UTC";

	# Select internationalisation properties
	i18n.defaultLocale = "en_US.UTF-8";
}
