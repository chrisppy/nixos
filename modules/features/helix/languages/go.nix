_: {
  flake.modules = {
    homeManager.dev =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          go
          gopls
          gotools
        ];
      };

    # Helix's side, in the wrapped hx (modules/features/helix).
    nixos.pc =
      { lib, pkgs, ... }:
      {
        programs.rebar.languages = {
          language = [
            {
              name = "go";
              auto-format = true;
              formatter = {
                command = lib.getExe' pkgs.gotools "goimports";
              };
            }
          ];

          language-server.gopls = {
            command = lib.getExe pkgs.gopls;
            config = {
              # Advanced gopls settings
              hints = {
                assignVariableTypes = true;
                compositeLiteralFields = true;
                parameterNames = true;
              };
              analyses = {
                unusedparams = true;
                shadow = true;
              };
              staticcheck = true;
            };
          };
        };
      };
  };
}
