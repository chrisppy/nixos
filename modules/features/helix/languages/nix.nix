_: {
  flake.modules = {
    # The language on pc hosts: its toolchain on the system, and its Helix
    # setup in the wrapped hx (modules/features/helix).
    nixos.pc =
      { pkgs, ... }:
      {
        # Toolchain, for the shell too.
        environment.systemPackages = with pkgs; [
          nixfmt
        ];

        # Only hx needs these: on its PATH alone.
        programs.rebar.extraPackages = with pkgs; [
          nil
          nixd
        ];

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
