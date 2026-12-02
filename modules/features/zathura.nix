{ inputs, ... }:
{
  # A wrapped zathura with its zathurarc in the store, colored from
  # base24-themes.
  flake.modules.nixos.pc =
    { config, ... }:
    {
      imports = [ inputs.nix-wrapper-modules.nixosModules.zathura ];

      wrappers.zathura = {
        enable = true;
        imports = [ inputs.base24-themes.wrapperModules.zathura ];
        base24 = {
          inherit (config.base24) theme;
          opacity = config.stylix.opacity.applications;
        };
      };

      home-manager.sharedModules = [ { stylix.targets.zathura.enable = false; } ];
    };
}
