_: {
  flake.modules = {
    # The language on pc hosts: its toolchain on the system, and its Helix
    # setup in the wrapped hx (modules/features/helix).
    nixos.pc =
      { pkgs, ... }:
      {
        # Toolchain, for the shell too.
        environment.systemPackages = with pkgs; [
          just
        ];

        programs.rebar.languages = {
          language = [
            {
              name = "just";
              auto-format = true;
            }
          ];
        };
      };
  };
}
