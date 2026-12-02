_: {
  flake.modules = {
    homeManager.dev =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          nil
          nixd
          nixfmt
        ];
      };

    # Helix's side, in the wrapped hx (modules/features/helix).
    nixos.pc = {
      programs.rebar.languages = {
        language = [
          {
            name = "nix";
            auto-format = true;
            formatter.command = "nixfmt";
          }
        ];
      };
    };
  };
}
