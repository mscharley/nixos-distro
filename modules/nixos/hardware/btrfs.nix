{ config, lib, ... }:
{
	imports = [
		../../services/snapper/nixos.nix
	];
	# The scrub module does not evaluate on a host without btrfs.
	services.btrfs.autoScrub.enable = lib.any (fs: fs.fsType == "btrfs") (lib.attrValues config.fileSystems);
}
