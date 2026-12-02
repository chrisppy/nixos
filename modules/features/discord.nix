_: {
  # Started minimized with niri (modules/features/niri/wm.nix).
  flake.modules.nixos.pc =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.discord ];
    };
}
