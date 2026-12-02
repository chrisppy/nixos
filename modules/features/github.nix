_: {
  # gh as git's credential helper for GitHub, which Home Manager's gh module
  # used to add to its gitconfig.
  flake.modules.nixos.pc =
    { lib, pkgs, ... }:
    {
      wrappers.git.settings.credential =
        lib.genAttrs
          [
            "https://github.com"
            "https://gist.github.com"
          ]
          (_: {
            helper = [
              ""
              "!${lib.getExe pkgs.gh} auth git-credential"
            ];
          });
    };

  flake.modules.homeManager.dev = {
    programs.gh = {
      enable = true;
      settings = {
        aliases = {
          co = "pr checkout";
          pv = "pr view";
        };
        editor = "hx";
        git_protocol = "ssh";
      };
    };
  };
}
