_: {
  flake.modules.homeManager.base =
    { steelPlugins, ... }:
    {
      programs.rebar = {
        plugins = [ steelPlugins.oil ];
        # Show dotfiles, hide git-ignored files; Enter opens in oil buffers.
        init = ''
          (require "oil/oil.scm")
          (oil-configure! #t #f)
          (define oil-keymaps (hash "normal" (hash "ret" ":oil-enter")))
          (define oil-keybindings (deep-copy-global-keybindings))
          (merge-keybindings oil-keybindings oil-keymaps)
          (set-global-buffer-or-extension-keymap (hash OIL-BUFFER-NAME oil-keybindings))
        '';
      };
    };
}
