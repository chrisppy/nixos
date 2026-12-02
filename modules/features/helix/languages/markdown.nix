_: {
  flake.modules = {
    # The language on pc hosts: its toolchain on the system, and its Helix
    # setup in the wrapped hx (modules/features/helix).
    nixos.pc =
      { lib, pkgs, ... }:
      {
        # Only hx needs these: on its PATH alone.
        programs.rebar.extraPackages = with pkgs; [
          ltex-ls
          marksman
        ];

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
