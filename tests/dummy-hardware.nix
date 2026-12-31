{ ... }:
{
	fileSystems."/" = {
		device = "/dev/null";
		fsType = "btrfs";
	};
	fileSystems."/home" = {
		device = "/dev/null";
		fsType = "btrfs";
	};
	system.stateVersion = "26.05";
}
