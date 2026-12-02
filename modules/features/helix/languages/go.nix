_: {
  flake.modules = {
    # The language on pc hosts: its toolchain on the system, and its Helix
    # setup in the wrapped hx (modules/features/helix).
    nixos.pc =
      { lib, pkgs, ... }:
      {
        # Toolchain, for the shell too.
        environment.systemPackages = with pkgs; [
          go
          gotools
        ];

        # Only hx needs these: on its PATH alone.
        programs.rebar.extraPackages = with pkgs; [
          gopls
        ];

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
