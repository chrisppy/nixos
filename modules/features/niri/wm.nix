_: {
  # niri as a nix-wrapper-modules wrapper: config.kdl is built (and checked
  # with `niri validate`) in the store, and the session runs the wrapper. The
  # other files here add to wrappers.niri.settings.
  flake.modules.nixos.niri =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      wrappers.niri.settings = {
        prefer-no-csd = _: { };
        cursor = {
          xcursor-theme = config.stylix.cursor.name;
          xcursor-size = config.stylix.cursor.size;
          hide-when-typing = _: { };
        };
        screenshot-path = "~/pictures/screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";
        window-rules = [
          {
            matches = [ { app-id = _: { custom = ''r#"^FreeCAD$"#''; }; } ];
            open-maximized-to-edges = true;
          }
        ];
        spawn-at-startup = [
          [
            (lib.getExe' pkgs.tailscale "tailscale")
            "systray"
          ]
          [
            (lib.getExe pkgs.discord)
            "--start-minimized"
          ]
        ];
      };

      programs.niri = {
        enable = true;
        package = config.wrappers.niri.wrapper;
        useNautilus = true;
        withXDG = true;
        withUWSM = true;
      };
    };
}
