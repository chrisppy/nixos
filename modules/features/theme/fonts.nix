_: {
  flake.modules.nixos.base =
    { config, pkgs, ... }:
    {
      ridgeline.theme.fonts = {
        monospace = {
          package = pkgs.nerd-fonts.fira-code;
          name = "FiraCode Nerd Font Mono";
        };
        serif = config.ridgeline.theme.fonts.monospace;
        sansSerif = config.ridgeline.theme.fonts.monospace;
        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };
        sizes = {
          applications = 11;
          desktop = 12;
          popups = 12;
          terminal = 11;
        };
      };
    };
}
