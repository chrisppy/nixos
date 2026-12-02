_: {
  flake.modules = {
    homeManager.dev =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          texlab
          texlive.combined.scheme-small
        ];
      };

    # Helix's side, in the wrapped hx (modules/features/helix).
    nixos.pc = {
      programs.rebar.languages = {
        language = [
          {
            name = "latex";
            auto-format = true;
            language-servers = [ "texlab" ];
          }
        ];

        language-server.texlab.config.texlab = {
          build = {
            # Use latexmk for automatic dependency management
            executable = "latexmk";
            args = [
              "-pdf"
              "-interaction=nonstopmode"
              "-synctex=1"
              "%f"
            ];
            onSave = true;
          };
          forwardSearch = {
            # Example: Opens the PDF in Zathura at the correct line
            executable = "zathura";
            args = [
              "--synctex-forward"
              "%l:1:%f"
              "%p"
            ];
          };
        };
      };
    };
  };
}
