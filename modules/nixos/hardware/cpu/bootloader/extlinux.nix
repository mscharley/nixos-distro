{ lib, ... }:
{
	# Write extlinux.conf for boards where U-Boot starts the kernel, such as the Raspberry Pi.
	boot.loader = {
		grub.enable = false;
		generic-extlinux-compatible.enable = true;
	};

	# fwupd is mostly for UEFI firmware, which these boards do not have. This also removes udisks.
	services.fwupd.enable = lib.mkOverride 900 false;
}
