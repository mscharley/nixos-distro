{ distro-inputs, bootloader, ... }:
{
	imports = [
		distro-inputs.nixos-hardware.nixosModules.common-cpu-intel
		./bootloader/${if bootloader == null then "secureboot" else bootloader}.nix
	];
}
