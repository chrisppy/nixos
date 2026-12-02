_: {
  flake.modules = {
    homeManager.dev =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          ltex-ls
          marksman
        ];
      };

    # Helix's side, in the wrapped hx (modules/features/helix).
    nixos.pc =
      { lib, pkgs, ... }:
      {
        programs.rebar.languages = {
          language = [
            {
              name = "markdown";
              language-servers = [
                "marksman"
                "ltex-ls"
              ];
              auto-format = true;
            }
          ];

          language-server = {
            marksman = {
              command = lib.getExe pkgs.marksman;
              args = [ "server" ];
            };
            ltex-ls = {
              command = lib.getExe pkgs.ltex-ls;
            };
          };
        };
      };
  };
}
