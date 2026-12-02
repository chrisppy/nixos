_: {
  flake.modules = {
    homeManager.dev =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          yaml-language-server
        ];
      };

    # Helix's side, in the wrapped hx (modules/features/helix).
    nixos.pc =
      { lib, pkgs, ... }:
      {
        programs.rebar.languages = {
          language = [
            {
              name = "yaml";
              auto-format = true;
            }
          ];
          language-server = {
            yaml-language-server = {
              command = lib.getExe pkgs.yaml-language-server;
              args = [ "--stdio" ];
            };
          };
        };
      };
  };
}
