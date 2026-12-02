{ config, ... }:
{
  # Host groups: every host imports base; desktops import pc (which brings
  # base), and niri desktops import niri (which brings pc).
  flake.modules.nixos = {
    pc = {
      imports = [ config.flake.modules.nixos.base ];

      hardware.graphics.enable = true;
    };
    niri.imports = [ config.flake.modules.nixos.pc ];
  };
}
