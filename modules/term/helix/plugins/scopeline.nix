_: {
  flake.modules.homeManager.base =
    { steelPlugins, ... }:
    {
      programs.rebar = {
        plugins = [ steelPlugins.scopeline ];
        init = ''
          (require "scopeline/scopeline.scm")
          (scopeline-configure! #:show-file? #f #:position 'bottom-left #:always-reserved? #t)
        '';
      };
    };
}
