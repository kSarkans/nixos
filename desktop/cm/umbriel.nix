{ pkgs, unstable, ... }:

{
  programs = {
    umbriel = {
      enable = true;
      package = unstable.umbriel;
    };
    kdeconnect.enable = true;
  };

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    wlr.enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-umbriel
      xdg-desktop-portal-gnome
    ];
    config = {
      umbriel = {
        default = [
          "umbriel"
          "gnome"
        ];
        "org.freedesktop.impl.portal.FileChooser" = [ "gnome" ];
      };
    };
  };

  services = {
    gvfs.enable = true;
    gnome.evolution-data-server.enable = true;
  };

  environment.systemPackages = with pkgs; [
    # GNOME
    nautilus
    baobab
    showtime
    resources
    loupe
    papers
    file-roller
    gnome-calculator
    gnome-calendar
    gnome-disk-utility
    gnome-logs
    # KDE
    kdePackages.kcolorscheme
  ];
}
