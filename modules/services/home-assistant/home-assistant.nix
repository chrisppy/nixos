{ config, inputs, ... }:
let
  inherit (config.flake.lib) mkDomain mkVHost;
in
{
  flake.modules.nixos.home-assistant =
    { config, pkgs, ... }:
    let
      # Track unstable: stable lags months behind upstream, and moving
      # Home Assistant backwards can break the schemas in .storage.
      unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
      cfg = config.services.home-assistant;
    in
    {
      services = {
        home-assistant = {
          enable = true;
          package = unstable.home-assistant;
          # Only Caddy reaches it (see http.server_host).
          openFirewall = false;

          # Integrations whose Python deps get baked into the package.
          # Anything set up through the UI also needs its domain here.
          extraComponents = [
            "analytics"
            "apple_tv"
            "backup"
            "bluetooth"
            "default_config"
            "go2rtc"
            "google_translate"
            "hue"
            "ipp"
            "isal"
            "marketplace"
            "met"
            "mobile_app"
            "radio_browser"
            "shopping_list"
            "sun"
            "zwave_js"
          ];

          config = {
            default_config = { };
            homeassistant = {
              time_zone = config.time.timeZone;
              # Links, notifications and the mobile app use this.
              external_url = "https://${mkDomain "ha"}";
            };

            # Caddy proxies ha.palmerlife.online to localhost.
            http = {
              # Listen on loopback only, so all access goes through Caddy's TLS.
              server_host = [
                "127.0.0.1"
                "::1"
              ];
              use_x_forwarded_for = true;
              trusted_proxies = [
                "127.0.0.1"
                "::1"
              ];
            };
          };
        };

        caddy.virtualHosts = mkVHost "ha" cfg.config.http.server_port;
      };

      # The bluetooth integration talks to BlueZ over D-Bus.
      hardware.bluetooth.enable = true;
    };
}
