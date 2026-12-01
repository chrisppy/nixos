_: {
  flake.modules.nixos.base = {
    programs.rebar.settings.keys.normal = {
      "C-left" = ":buffer-previous";
      "C-right" = ":buffer-next";
      n = {
        a = ":buffer-close-all";
        c = ":buffer-close";
        f = ":buffer-close!";
        s = ":write";
      };
    };
  };
}
