{ ... }:
{
	# Write extlinux.conf for boards where U-Boot starts the kernel, such as the Raspberry Pi.
	boot.loader = {
		grub.enable = false;
		generic-extlinux-compatible.enable = true;
	};
}
