{ config, lib, ... }:
{
	# Snapshots of /home, when it is a btrfs subvolume of its own.
	config = lib.mkIf (config.fileSystems ? "/home" && config.fileSystems."/home".fsType == "btrfs") {
		services.snapper = {
			snapshotInterval = "hourly";
			persistentTimer = true;

			configs = {
				home = {
					SUBVOLUME = "/home";
					TIMELINE_CREATE = true;
					TIMELINE_CLEANUP = true;

					TIMELINE_LIMIT_YEARLY = 0;
					TIMELINE_LIMIT_QUARTERLY = 0;
					TIMELINE_LIMIT_MONTHLY = 0;
					TIMELINE_LIMIT_WEEKLY = 0;
					TIMELINE_LIMIT_DAILY = 7;
					TIMELINE_LIMIT_HOURLY = 8;
				};
			};
		};

		# Snapper needs this subvolume, but does not create it. The colons leave the mode and the owner of
		# an existing one unchanged.
		systemd.tmpfiles.settings.snapper."/home/.snapshots".v = {
			mode = ":0750";
			user = ":root";
			group = ":root";
		};
	};
}
