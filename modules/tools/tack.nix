{ inputs, ... }:
{
  flake.modules.nixos = {
    # tack CLI for relocking .tack pins in this repo and the red-oxide ones.
    # nixpkgs' programs.tack ships 1.0.x, so install the v2 pin instead.
    base =
      { pkgs, ... }:
      {
        environment.systemPackages = [
          inputs.tack.packages.${pkgs.stdenv.hostPlatform.system}.tack
        ];
      };
  };
}
