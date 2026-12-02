_: {
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      ridgeline.theme.cursor = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Amber";
        size = 24;
      };
    };
}
