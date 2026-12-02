_: {
  flake.modules = {
    # The language on pc hosts: its toolchain on the system, and its Helix
    # setup in the wrapped hx (modules/features/helix).
    nixos.pc =
      { pkgs, ... }:
      {
        # Toolchain, for the shell too.
        environment.systemPackages = with pkgs; [
          clippy
          rustfmt
        ];

        # Only hx needs these: on its PATH alone.
        programs.rebar.extraPackages = with pkgs; [
          rust-analyzer
        ];

        programs.rebar.languages = {
          language = [
            {
              name = "rust";
              auto-format = true;
            }
          ];

          language-server = {
            rust-analyzer.config.rust-analyzer = {
              checkOnSave.command = "clippy";
              cargo.allFeatures = true;
              procMacro.enable = true;
            };
          };
        };
      };
  };
}
