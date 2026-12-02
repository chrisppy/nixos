_: {
  # Lowercase XDG user dirs (~/documents, ~/downloads, ...). user-dirs.defaults
  # is what xdg-user-dirs-update writes ~/.config/user-dirs.dirs from, and the
  # user unit runs it at login, creating the folders.
  flake.modules.nixos.base =
    { lib, pkgs, ... }:
    {
      environment = {
        systemPackages = [ pkgs.xdg-user-dirs ];
        etc."xdg/user-dirs.defaults".text = lib.generators.toKeyValue { } {
          DESKTOP = "desktop";
          DOCUMENTS = "documents";
          DOWNLOAD = "downloads";
          MUSIC = "music";
          PICTURES = "pictures";
          PUBLICSHARE = "share";
          TEMPLATES = "templates";
          VIDEOS = "videos";
        };
      };

      systemd.user.services.xdg-user-dirs = {
        description = "Create the XDG user dirs";
        wantedBy = [ "default.target" ];
        serviceConfig = {
          Type = "oneshot";
          ExecStart = lib.getExe' pkgs.xdg-user-dirs "xdg-user-dirs-update";
        };
      };
    };
}
