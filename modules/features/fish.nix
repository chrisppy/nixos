{ config, inputs, ... }:
let
  inherit (config.flake.meta.owner) username;
in
{
  # A wrapped fish as everyone's shell, colored from base24-themes. It still
  # reads /etc/fish (NixOS's environment and completions), and takes over
  # what Home Manager's fish module did for the owner: their session
  # variables and shell aliases, and the starship, direnv, eza and yazi
  # integrations.
  flake.modules.nixos.base =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      hm = config.home-manager.users.${username};
      starship = config.wrappers.starship;

      # Home Manager's session variables, translated to fish the way its fish
      # module does (in a function, so the script's `return` guard works).
      hmSessionVars = pkgs.runCommandLocal "hm-session-vars.fish" { } ''
        (
          echo "function setup_hm_session_vars"
          ${lib.getExe pkgs.babelfish} < ${hm.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh
          echo "end"
          echo "setup_hm_session_vars"
          echo "functions -e setup_hm_session_vars"
        ) > $out
      '';
    in
    {
      imports = [ inputs.nix-wrapper-modules.nixosModules.fish ];

      wrappers.fish = {
        imports = [ inputs.base24-themes.wrapperModules.fish ];
        base24 = { inherit (config.base24) theme; };

        # Keep reading /etc/fish: NixOS's PATH, environment and completions.
        flags."--no-config" = false;

        shellAliases = hm.home.shellAliases // {
          open = lib.getExe' pkgs.xdg-utils "xdg-open";
          ns = lib.getExe pkgs.nix-search-cli;
          "nf." = "nix fmt .";

          h = "history";
          c = "clear";

          # eza (Home Manager's eza integration)
          ls = "eza";
          ll = "eza -l";
          la = "eza -a";
          lt = "eza --tree";
          lla = "eza -la";
          tree = "eza --tree";

          # Git
          gs = "git status";
          ga = "git add";
          "ga." = "git add .";
          gch = "git checkout";
          gchb = "git checkout -b";
          gc = "git commit -s";
          gcm = "git commit -sm";
          gca = "git commit -sam";
          gb = "git branch";
          gp = "git push";
          gpl = "git pull";
        };

        plugins = with pkgs.fishPlugins; [
          autopair
          done
        ];

        configFile.content = ''
          if test "$USER" = ${username}
            source ${hmSessionVars}
          end

          function gpa --description "Pull all git repos in subdirectories"
            for d in */
              git -C $d pull
            end
          end

          # yazi, changing to the directory it was left in (Home Manager's
          # yazi integration).
          function y
            set -l tmp (mktemp -t "yazi-cwd.XXXXX")
            command yazi $argv --cwd-file="$tmp"
            if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
              builtin cd -- "$cwd"
            end
            rm -f -- "$tmp"
          end

          if status is-interactive
            ${lib.getExe pkgs.direnv} hook fish | source

            # starship's init calls the unwrapped binary, so it needs the
            # config path itself.
            if test "$TERM" != dumb
              set -gx STARSHIP_CONFIG ${starship.constructFiles."starship.toml".outPath}
              ${lib.getExe' starship.wrapper "starship"} init fish | source
            end
          end
        '';
      };

      programs.fish = {
        enable = true;
        package = config.wrappers.fish.wrapper;
      };
      users.users.${username}.shell = config.programs.fish.package;

      # Stylix themes fish from both /etc/fish and Home Manager.
      stylix.targets.fish.enable = false;
      home-manager.sharedModules = [ { stylix.targets.fish.enable = false; } ];
    };
}
