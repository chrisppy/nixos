{ inputs, ... }:
{
  # A wrapped mpv, colored from base24-themes. pressbox plays podcasts with it
  # (modules/features/pressbox.nix).
  flake.modules.nixos.pc =
    { config, ... }:
    {
      imports = [ inputs.nix-wrapper-modules.nixosModules.mpv ];

      wrappers.mpv = {
        enable = true;
        imports = [ inputs.base24-themes.wrapperModules.mpv ];
        base24 = { inherit (config.base24) theme; };
      };

      home-manager.sharedModules = [ { stylix.targets.mpv.enable = false; } ];
    };
}
