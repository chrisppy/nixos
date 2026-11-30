{ config, ... }:
{
  configurations.nixos.iso.module =
    { modulesPath, ... }:
    {
      imports = with config.flake.modules.nixos; [
        "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix"

        base
        bcachefs
        zfs
      ];
    };
}
