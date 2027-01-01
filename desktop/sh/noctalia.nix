{ pkgs, ... }:

{
  programs.noctalia = {
    enable = true;
    # recommendedServices.enable = true;
  };
  environment.systemPackages = with pkgs; [
    # for brightness control
    ddcutil
    # for video wallpapers plugin
    mpvpaper
    mpv
  ];
}
