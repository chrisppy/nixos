_: {
  flake.modules = {
    # The language on pc hosts: its toolchain on the system, and its Helix
    # setup in the wrapped hx (modules/features/helix).
    nixos.pc =
      { lib, pkgs, ... }:
      {
        # Only hx needs these: on its PATH alone.
        programs.rebar.extraPackages = with pkgs; [
          yaml-language-server
        ];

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
