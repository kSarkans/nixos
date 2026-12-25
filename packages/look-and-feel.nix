{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    libsForQt5.qtstyleplugin-kvantum
    qt6Packages.qtstyleplugin-kvantum
    libsForQt5.qt5ct
    qt6Packages.qt6ct

    vanilla-dmz
    bibata-cursors
    adwaita-icon-theme
    kdePackages.breeze
    kdePackages.breeze-icons
    kdePackages.breeze-gtk
  ];

  fonts.packages = with pkgs; [
    inter
    maple-mono.NF
    nerd-fonts.agave
    nerd-fonts.zed-mono
    nerd-fonts.fira-code
    nerd-fonts.bigblue-terminal
    nerd-fonts.jetbrains-mono
    adwaita-fonts
  ];
}
