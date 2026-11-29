{ inputs, ... }:
{
  flake.modules.homeManager.base =
    { lib, pkgs, ... }:
    {
      _module.args.steelPlugins = inputs.rebar.lib.steelPlugins pkgs;

      stylix.targets.helix.enable = true;

      # Sets up programs.helix with steelix. The plugin files next to this one
      # add their plugins and their part of init.scm.
      programs.rebar = {
        enable = true;
        # Steel's own modules, which the plugin configuration below uses.
        init = lib.mkBefore ''
          (require "helix/configuration.scm")
          (require "helix/keymaps.scm")
          (require "helix/editor.scm")
          (require "helix/misc.scm")
          (require "helix/commands.scm")
          (require "helix/components.scm")
        '';
      };

      # Steel's language server, for init.scm and the plugins.
      programs.helix = {
        extraPackages = [ pkgs.steel-language-server ];
        languages = {
          language-server.steel-language-server.command = "steel-language-server";
          language = [
            {
              name = "scheme";
              language-servers = [ "steel-language-server" ];
            }
          ];
        };
      };
    };
}
