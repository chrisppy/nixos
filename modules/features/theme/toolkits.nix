# GTK and Qt apps are colored by base24-themes (nixosModules.toolkits), with
# the icon theme, fonts and cursor from ridgeline.theme.
{ inputs, ... }:
{
  flake.modules.nixos = {
    # base24-themes writes the GTK settings with dconf, and Home Manager's
    # activation fails with "name is not activatable" without its D-Bus
    # service.
    base.programs.dconf.enable = true;

    pc =
      { config, ... }:
      let
        inherit (config.ridgeline.theme) cursor fonts icons;
        font = f: {
          inherit (f) name package;
          size = fonts.sizes.applications;
        };
      in
      {
        imports = [ inputs.base24-themes.nixosModules.toolkits ];

        base24 = {
          gtk.enable = true;
          qt.enable = true;
          toolkits = {
            iconTheme = { inherit (icons) name package; };
            font = font fonts.sansSerif;
            monospaceFont = font fonts.monospace;
            cursorTheme = { inherit (cursor) name package size; };
          };
        };
      };
  };
}
