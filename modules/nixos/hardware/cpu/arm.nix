{ bootloader, ... }:
{
	imports = [ ./bootloader/${if bootloader == null then "systemd-boot" else bootloader}.nix ];
}
