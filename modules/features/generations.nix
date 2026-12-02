_: {
  # Garbage collection: weekly, drop system (and root's) generations older
  # than 30 days, then everything nothing references any more. The current
  # generation is always kept. During a build, Nix also collects on its own
  # when free space drops under min-free, until there's max-free.
  flake.modules.nixos.base = {
    nix = {
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 30d";
        randomizedDelaySec = "1h";
      };
      settings = {
        min-free = 5 * 1024 * 1024 * 1024; # 5 GiB
        max-free = 20 * 1024 * 1024 * 1024; # 20 GiB
      };
    };
  };
}
