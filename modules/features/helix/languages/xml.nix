_: {
  # Helix's side, in the wrapped hx (modules/features/helix).
  flake.modules.nixos.pc = {
    programs.rebar.languages = {
      language = [
        {
          name = "xml";
          auto-format = true;
        }
      ];
    };
  };
}
