_: {
  configurations.nixos.iso.module =
    { lib, ... }:
    {
      # The installer profile turns on NetworkManager (`nmtui` for wifi), so,
      # like smoky, turn off the networkd setup from modules/features/network.nix.
      networking = {
        hostName = "ridgeline";
        useNetworkd = lib.mkForce false;
      };
      systemd.network.enable = lib.mkForce false;
    };
}
