_: {
  flake.modules.nixos.media =
    { unstable, ... }:
    {
      # MakeMKV deletes old releases from its server, so stable's version stops
      # building as soon as a new one ships; unstable tracks the current release.
      environment.systemPackages = [
        unstable.makemkv
      ];
    };
}
