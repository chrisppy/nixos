_: {
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.dig ];

      networking = {
        domain = "palmer.lan";
        useNetworkd = true;
      };
      systemd.network.enable = true;
    };
}
