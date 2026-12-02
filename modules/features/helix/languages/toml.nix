_: {
  flake.modules = {
    homeManager.dev =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          taplo
        ];
      };

    # Helix's side, in the wrapped hx (modules/features/helix).
    nixos.pc =
      { lib, pkgs, ... }:
      {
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
