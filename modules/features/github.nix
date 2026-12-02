_: {
  # gh, with its config.yml from Nix, and as git's credential helper for
  # GitHub (which Home Manager's gh module added to its gitconfig).
  flake.modules.nixos.pc =
    { lib, pkgs, ... }:
    let
      settings = {
        version = "1";
        aliases = {
          co = "pr checkout";
          pv = "pr view";
        };
        editor = "hx";
        git_protocol = "ssh";
      };

      # gh keeps its login (hosts.yml) next to config.yml, so GH_CONFIG_DIR
      # can't point into the store. The wrapper links the store config.yml
      # into ~/.config/gh instead, as Home Manager's module did.
      gh = pkgs.symlinkJoin {
        name = "gh-wrapped";
        paths = [ pkgs.gh ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/gh --run ${lib.escapeShellArg ''
            dir="''${GH_CONFIG_DIR:-''${XDG_CONFIG_HOME:-$HOME/.config}/gh}"
            mkdir -p "$dir"
            ln -sfn ${(pkgs.formats.yaml { }).generate "gh-config.yml" settings} "$dir/config.yml"
          ''}
        '';
        inherit (pkgs.gh) meta;
      };
    in
    {
      environment.systemPackages = [ gh ];

      wrappers.git.settings.credential =
        lib.genAttrs
          [
            "https://github.com"
            "https://gist.github.com"
          ]
          (_: {
            helper = [
              ""
              "!${lib.getExe gh} auth git-credential"
            ];
          });
    };
}
