{ config, inputs, ... }:
let
  inherit (config.flake.meta.owner) username;
in
{
  # Installer ISO: `just iso`, or `nix build .#iso`. Boots with base (the
  # owner's user, shell, ssh key, nix settings and caches, nixos-facter, tack)
  # plus the disko CLI, so a new host can be set up straight from this repo.
  configurations.nixos.iso.module =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      # Same pin as sideling: the ISO supports both ZFS and bcachefs, so it
      # hits the same bcachefs-tools build break on 6.18.64+.
      # TODO: drop with sideling's pin (see hosts/sideling/host.nix).
      boot.kernelPackages = lib.mkOverride 40 inputs.nixpkgs-kernel.legacyPackages.x86_64-linux.linuxKernel.packages.linux_6_18;

      environment = {
        # The checkout this ISO was built from, for offline installs:
        # `sudo disko-install --flake /etc/ridgeline#<host> --disk main /dev/...`
        etc.ridgeline.source = inputs.self;
        systemPackages = [
          # disko and disko-install, matching the disko module in base
          inputs.disko.packages.${pkgs.stdenv.hostPlatform.system}.disko
          pkgs.git
          pkgs.just
        ];
      };

      image.baseName = lib.mkForce "ridgeline-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}";

      nixpkgs.hostPlatform = "x86_64-linux";

      # Log in as the owner (fish, sudo-rs without a password) rather than
      # the installer's `nixos` user.
      services.getty.autologinUser = lib.mkForce username;

      # No sops key on the ISO, so no password secret: the owner keeps an
      # empty password, as before passwords were declarative.
      sops.secrets = lib.mkForce { };
      users = {
        mutableUsers = lib.mkForce true;
        users.${username} = {
          hashedPasswordFile = lib.mkForce null;
          initialPassword = "";
        };
      };

      system.stateVersion = "26.05";
      time.timeZone = "America/New_York";
    };

  perSystem =
    { lib, system, ... }:
    {
      packages = lib.optionalAttrs (system == "x86_64-linux") {
        iso = config.flake.nixosConfigurations.iso.config.system.build.isoImage;
      };
    };
}
