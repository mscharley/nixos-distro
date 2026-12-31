{
  description = "Testing configurations to test building of the distro";

  inputs = {
    distro.url = "path:../";
  };

  outputs =
    { distro, ... }:
    let
      commonServices = [
        "tailscale"
        "1password"
      ];
      allowUnfreePackages = [
        "steam"
        "steam-unwrapped"
        "steamcmd"
        "1password"
        "1password-cli"
        "discord"
        "discord-unwrapped"
        "symbola"
      ];
    in
    {
      nixosConfigurations.laptop = distro.lib.genSystem {
        hostname = "laptop";
        system = "x86_64-linux";
        formFactor = "laptop";
        hardwareProfile = "framework-12th-gen-intel";
        cpu = "intel";
        roles = [ "software-development" ];
        services = commonServices;
        modules = [ ./dummy-hardware.nix ];
        allowUnfreePackages = allowUnfreePackages;
      };
      nixosConfigurations.desktop = distro.lib.genSystem {
        hostname = "desktop";
        system = "x86_64-linux";
        formFactor = "desktop";
        cpu = "amd";
        roles = [
          "software-development"
          "gaming"
        ];
        services = commonServices;
        modules = [
          ./dummy-hardware.nix
          { distro.secureboot.measuredBoot.enable = true; }
        ];
        allowUnfreePackages = allowUnfreePackages;
      };
      nixosConfigurations.arm = distro.lib.genSystem {
        hostname = "arm";
        system = "aarch64-linux";
        formFactor = "server";
        cpu = "arm";
        roles = [ "software-development" ];
        modules = [ ./dummy-hardware.nix ];
        allowUnfreePackages = allowUnfreePackages;
      };
      nixosConfigurations.raspberry-pi = distro.lib.genSystem {
        hostname = "raspberry-pi";
        system = "aarch64-linux";
        formFactor = "server";
        cpu = "arm";
        hardwareProfile = "raspberry-pi-5";
        bootloader = "extlinux";
        modules = [ ./dummy-hardware.nix ];
        allowUnfreePackages = allowUnfreePackages;
      };
      darwinConfigurations.mac = distro.lib.genDarwinSystem {
        username = "tester";
        system = "aarch64-darwin";
        roles = [ "software-development" ];
      };
    };
}
