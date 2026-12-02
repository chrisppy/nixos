_: {
  flake.modules = {
    homeManager.dev =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          clang
          clang-tools
          gdb
        ];
      };

    # Helix's side, in the wrapped hx (modules/features/helix).
    nixos.pc =
      { lib, pkgs, ... }:
      {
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
