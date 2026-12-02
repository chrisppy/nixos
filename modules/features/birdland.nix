{ config, inputs, ... }:
let
  inherit (config.flake.lib) mkDomain;

  # Both classes below use the module; the key keeps it imported once.
  birdland = {
    key = "birdland";
    imports = [ inputs.birdland.nixosModules.default ];
  };
in
{
  flake.modules = {
    nixos.greetd =
      { pkgs, ... }:
      {
        imports = [ birdland ];

        programs.birdland.gate = {
          enable = true;
          wallpaper = inputs.self + "/assets";
          theme.scheme = "birdland";
          font = {
            family = "Inter";
            package = pkgs.inter;
          };
        };
      };
    # The suite, its apps installed as wrappers with these settings baked in
    # and run as systemd user units in the graphical session.
    nixos.niri =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      {
        imports = [ birdland ];
        programs.birdland = {
          enable = true;
          systemd.enable = true;
          theme.scheme = "birdland";
          font = {
            family = "Inter";
            package = pkgs.inter;
          };

          bullpen = {
            enable = true;
            position = "top";
            units = "imperial";
            clock.format = "HH:mm";
            date.format = "MMM dd";
            feeds.command = "${lib.getExe' config.wrappers.kitty.wrapper "kitty"} --class pressbox -e pressbox";
            weather = {
              latitude = 39.41;
              longitude = -77.29;
            };
            layout = {
              left = [
                "workspaces"
                "title"
              ];
              center = [
                "dnd"
                "feeds"
                "date"
                "clock"
                "weather"
                "idle-inhibitor"
              ];
              right = [
                "tray"
                [
                  "volume"
                  "microphone"
                ]
                [
                  "network"
                  "battery"
                  "temperature"
                  "cpu"
                  "memory"
                  "gpu"
                ]
              ];
            };
          };

          dugout.enable = true;

          lineup = {
            enable = true;
            iconSize = 24;
            position = "bottom";
            favorites = [
              "freecad"
              "chromium-browser"
            ];
          };

          jumbotron = {
            enable = true;
            position = "top";
          };

          outfield = {
            enable = true;
            wallpaper = inputs.self + "/assets";
            interval = 30;
            shuffle = true;
          };

          announcer = {
            enable = true;
            position = "top-right";
          };

          tarp.enable = true;
        };

        # The feeds indicator's server. Bullpen also reads it from
        # pressbox's client.json, but nothing writes that file now that the
        # clients are wrappers (modules/features/pressbox.nix).
        systemd.user.services.bullpen.environment.PRESSBOX_SERVER = "https://${mkDomain "feeds"}";
      };
  };
}
