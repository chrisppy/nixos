_: {
  flake.modules = {
    nixos.niri = {
      programs.niri = {
        enable = true;
        useNautilus = true;
        withXDG = true;
        withUWSM = true;
      };
    };

    homeManager.niri =
      { lib, pkgs, ... }:
      {
        wayland.windowManager.niri = {
          enable = true;
          settings = {
            prefer-no-csd = true;
            cursor.hide-when-typing = true;
            screenshot-path = "~/pictures/screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";
            window-rule = [
              {
                match._props.app-id._raw = ''r#"^FreeCAD$"#'';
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
        };
      };
  };
}
