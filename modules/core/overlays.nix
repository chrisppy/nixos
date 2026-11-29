{ inputs, ... }:
{
  flake.modules.nixos.base = {
    nixpkgs.overlays = [
      # deno (rusty-v8) fails to build and isn't cached on nixos-26.05; yt-dlp
      # needs it as its JS runtime, so mpv's scripts pull it in. Take the
      # cached one from unstable until 26.05 builds it again.
      (_final: prev: {
        inherit (inputs.nixpkgs-unstable.legacyPackages.${prev.stdenv.hostPlatform.system}) deno;
      })
    ];
  };
}
