_: {
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      ridgeline.theme.icons = {
        package = pkgs.yaru-theme;
        name = "Yaru-sage";
      };
    };
}
