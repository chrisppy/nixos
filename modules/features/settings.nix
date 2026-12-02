_: {
  flake.modules.nixos.base = {
    nixpkgs.config.allowUnfree = true;

    nix = {
      settings = {
        auto-optimise-store = true;
        experimental-features = [
          "nix-command"
          "flakes"
          "pipe-operators"
        ];
        substituters = [
          "https://red-oxide.cachix.org"
          "https://cache.manic.systems"
        ];
        trusted-substituters = [
          "https://red-oxide.cachix.org"
          "https://cache.manic.systems"
        ];
        trusted-public-keys = [
          "red-oxide.cachix.org-1:kX7CnXH4XIGlSiCojVBNK3zcka8p2po2PnfNToDYauI="
          "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
        ];
        warn-dirty = false;
      };
    };
  };
}
