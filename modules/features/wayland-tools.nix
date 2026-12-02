_: {
  flake.modules.nixos.pc =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        brightnessctl
        grim
        slurp
        waypipe
        wev
        wl-clipboard
        wlr-randr
        wf-recorder
        xwayland-satellite
      ];
    };
}
