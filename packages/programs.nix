{ pkgs, unstable, ... }:

{
  services.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
  };

  programs.gamemode.enable = true;
  programs.chromium.enable = true;
  programs.amnezia-vpn.enable = true;

  programs.steam = {
    enable = true;
    package = pkgs.steamWithMillennium;
    protontricks.enable = true;
    extraPackages = with pkgs; [
      vanilla-dmz
      bibata-cursors
      kdePackages.breeze-icons
    ];
  };

  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
      obs-vaapi
      obs-gstreamer
      obs-vkcapture
    ];
  };

  environment.systemPackages = with pkgs; [
    # Stable
    alacritty
    kitty
    cloc
    neovide
    lldb
    chromium
    telegram-desktop
    yandex-music
    rocketchat-desktop
    valgrind
    kdePackages.kdenlive
    dconf-editor
    kdePackages.kate
    opencode
    opencode-desktop

    # Unstable
    unstable.neovim
    unstable.zed-editor
    unstable.helix
  ];

  environment.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "emacs";
  };
}
