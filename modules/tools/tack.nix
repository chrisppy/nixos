_: {
  flake.modules.nixos = {
    # tack CLI for relocking .tack pins in this repo and the red-oxide ones
    base = {
      programs.tack.enable = true;
    };
  };
}
