{ inputs, ... }:

let
  base24 = inputs.base24-themes.lib.base24;
in
{
  # Helix's colors come from base24-themes, baked into the wrapped hx
  # (modules/features/helix), rather than Stylix's Home Manager target.
  flake.modules.nixos.base =
    { config, ... }:
    {
      programs.rebar = {
        themes.base24 = base24.apps.helix {
          theme = base24.themes.${config.base24.theme};
          transparent = config.stylix.opacity.terminal != 1.0;
        };
        settings.theme = "base24";
      };

      home-manager.sharedModules = [ { stylix.targets.helix.enable = false; } ];
    };
}
