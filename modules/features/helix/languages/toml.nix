_: {
  flake.modules = {
    # The language on pc hosts: its toolchain on the system, and its Helix
    # setup in the wrapped hx (modules/features/helix).
    nixos.pc =
      { lib, pkgs, ... }:
      {
        # Toolchain, for the shell too.
        environment.systemPackages = with pkgs; [
          taplo
        ];

        programs.rebar.languages = {
          language = [
            {
              name = "toml";
              auto-format = true;
              # Taplo is both the LSP and the formatter
              formatter = {
                command = lib.getExe pkgs.taplo;
                args = [
                  "fmt"
                  "-"
                ];
              };
            }
          ];

          language-server.taplo = {
            command = lib.getExe pkgs.taplo;
            args = [
              "lsp"
              "stdio"
            ];
          };
        };
      };
  };
}
