{ inputs, ... }:
{
  flake.modules = {
    homeManager = {
      base =
        { pkgs, ... }:
        {
          home.packages = with pkgs; [
            kitty.terminfo
          ];
        };
      gui =
        { pkgs, ... }:
        {
          home.packages = [ pkgs.xterm ];
        };
    };

    # A wrapped kitty with its kitty.conf in the store, colored from
    # base24-themes. The font and opacity still come from Stylix's settings.
    nixos.pc =
      { config, ... }:
      let
        inherit (config.stylix) fonts opacity;
      in
      {
        imports = [ inputs.nix-wrapper-modules.nixosModules.kitty ];

        wrappers.kitty = {
          enable = true;
          imports = [ inputs.base24-themes.wrapperModules.kitty ];
          base24 = {
            inherit (config.base24) theme;
            opacity = opacity.terminal;
          };
          font = {
            inherit (fonts.monospace) name;
            size = fonts.sizes.terminal;
          };
        };

        home-manager.sharedModules = [ { stylix.targets.kitty.enable = false; } ];
      };
  };
}
