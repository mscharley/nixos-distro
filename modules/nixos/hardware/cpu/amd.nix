{ distro-inputs, bootloader, ... }:
{
	imports = [
		distro-inputs.nixos-hardware.nixosModules.common-cpu-amd
		./bootloader/${if bootloader == null then "secureboot" else bootloader}.nix
	];
}
