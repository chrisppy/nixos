_: {
  flake.modules.nixos.design.programs.freecad = {
    enable = true;
    plugins = {
      fasteners = false;
      history = true;
      sheet-metal = false;
    };
    pythons = [
      (
        ps: with ps; [
          lxml
          requests
          pyjwt
          tzlocal
        ]
      )
    ];
    makeWrapperFlags = [
      "--set-default"
      "QT_FONT_DPI"
      "80"
    ];
    # Seeds for ~/.config/FreeCAD/{user,system}.cfg. The wrapper only copies
    # one when that file doesn't exist yet, so FreeCAD keeps its own changes.
    userCfg = ./config/user.cfg;
    systemCfg = ./config/system.cfg;
  };
}
