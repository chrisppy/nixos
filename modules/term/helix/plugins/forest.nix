_: {
  flake.modules.homeManager.base =
    { steelPlugins, ... }:
    {
      programs.rebar = {
        plugins = [ steelPlugins.forest ];
        init = ''
          (require "forest/forest.scm")
          (forest-snack-circular-keybinds #t)
          (forest-set-style! 'snacks)
          (forest-configure! 'left #:ignore (list ".git" "target" ".cache"))
        '';
      };
    };
}
