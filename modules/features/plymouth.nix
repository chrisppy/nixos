_: {
  flake.modules.nixos.plymouth = {
    # The base24-themes splash (modules/features/theme/theme.nix imports it):
    # the theme's background with the NixOS logo turning.
    base24.plymouth.enable = true;

    boot = {
      plymouth.enable = true;
      consoleLogLevel = 3;
      initrd.verbose = false;
      kernelParams = [
        "quiet"
        "udev.log_level=3"
        "systemd.show_status=auto"
      ];
      loader.timeout = 0;
    };
  };
}
