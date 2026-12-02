_: {
  flake.modules = {
    # The language on pc hosts: its toolchain on the system, and its Helix
    # setup in the wrapped hx (modules/features/helix).
    nixos.pc =
      { lib, pkgs, ... }:
      {
        # Toolchain, for the shell too.
        environment.systemPackages = with pkgs; [
          clang
          clang-tools
          gdb
        ];

        programs.rebar.languages = {
          language = [
            {
              name = "c";
              auto-format = true;
            }
            {
              name = "cpp";
              auto-format = true;
            }
          ];

          language-server = {
            clangd.command = lib.getExe' pkgs.clang-tools "clangd";
          };
        };
      };
  };
}
