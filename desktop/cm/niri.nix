{ pkgs, ... }:

{
  programs = {
    niri = {
      enable = true;
      useNautilus = true;
    };
    kdeconnect.enable = true;
  };

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    wlr.enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
    ];
  };

  services = {
    gvfs.enable = true;
    gnome.evolution-data-server.enable = true;
  };

  hardware.i2c.enable = true;
  boot.kernelModules = [ "i2c-dev" ];
  users.users.ksarkans.extraGroups = [ "i2c" ];

  environment.systemPackages = with pkgs; [
    # Base
    xwayland-satellite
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
