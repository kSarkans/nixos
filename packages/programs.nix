{ pkgs, unstable, ... }:

{
  services = {
    emacs = {
      enable = true;
      package = pkgs.emacs-pgtk;
    };
  };

  programs = {
    gamemode.enable = true;
    chromium.enable = true;
    amnezia-vpn.enable = true;
    steam = {
      enable = true;
      protontricks.enable = true;
      extraPackages = with pkgs; [
        vanilla-dmz
        bibata-cursors
        kdePackages.breeze-icons
      ];
    };
    obs-studio = {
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
  };

  environment = {
    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "emacs";
    };
    systemPackages = with pkgs; [
      #--------------------------------
      # Stable
      #--------------------------------

      # Internet
      chromium
      firefox
      telegram-desktop
      rocketchat-desktop
      qbittorrent

      # Multimedia
      kdePackages.kdenlive
      yandex-music

      # Development
      neovide
      kdePackages.kate
      opencode
      opencode-desktop
      lldb
      valgrind
      cloc

      # Graphics
      krita
      gimp

      # System
      alacritty
      kitty
      dconf-editor

      # Utilities
      bazaar

      #--------------------------------
      # Unstable
      #--------------------------------

      # Development
      unstable.neovim
      unstable.zed-editor
      unstable.helix
    ];
  };
}
