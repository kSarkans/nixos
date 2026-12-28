{ pkgs, ... }:

{
  programs = {
    uwsm.enable = true;
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
    dconf.enable = true;
    kdeconnect.enable = true;
  };
  services.hypridle.enable = true;
  security.polkit.enable = true;
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    wlr.enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gnome
    ];
    config = {
      hyprland = {
        default = [
          "hyprland"
          "gnome"
        ];
      };
    };
  };

  systemd.user.services.hyprpolkitagent = {
    description = "Hyprland Polkit Agent";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
      Slice = "session.slice";
    };
  };

  environment.systemPackages = with pkgs; [
    # Necessary
    hyprpolkitagent
    # mako
    # hyprlauncher
    # waybar
    wl-clipboard

    # Recommended
    # hyprpaper
    hyprcursor
    # hypridle
    # hyprlock

    # KDE
    # kdePackages.kio-extras
    # kdePackages.dolphin
    # kdePackages.kate
    # kdePackages.filelight
    # haruna

    # GNOME
    # dconf-editor
  ];
}
