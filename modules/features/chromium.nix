{ inputs, ... }:
{
  # Chromium with its toolbar colored from base24-themes, through NixOS's
  # Chromium policies (Stylix's NixOS target did the same from its scheme).
  flake.modules.nixos.pc =
    { config, pkgs, ... }:
    let
      base24 = inputs.base24-themes.lib.base24;
    in
    {
      environment.systemPackages = [ pkgs.chromium ];

      programs.chromium = {
        enable = true;
        extraOpts.BrowserThemeColor = "#${(base24.getColors base24.themes.${config.base24.theme}).base00}";
      };

      stylix.targets.chromium.enable = false;
    };
}
