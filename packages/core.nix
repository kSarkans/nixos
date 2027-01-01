{ pkgs, unstable, ... }:

{
  nixpkgs.config.allowUnfree = true;

  services = {
    gnome = {
      gnome-keyring.enable = true;
      gnome-online-accounts.enable = true;
    };
    flatpak.enable = true;
  };

  programs = {
    zsh = {
      enable = true;
      ohMyZsh = {
        enable = true;
        theme = "bira";
        plugins = [
          "git"
          "z"
          "sudo"
        ];
      };
      shellAliases = {
        ll = "ls -lh --group-directories-first";
        la = "ls -lha --group-directories-first";
        ff = "fastfetch";
        mf = "microfetch";
        cls = "clear && fastfetch";
        clsm = "clear && microfetch";
      };
    };
    appimage = {
      enable = true;
      binfmt = true;
    };
    dconf.enable = true;
  };

  users.defaultUserShell = pkgs.zsh;

  environment = {
    sessionVariables = {
      DOTNET_ROOT = "${pkgs.dotnet-sdk_10}/share/dotnet";
      DOTNET_ROOT_X64 = "${pkgs.dotnet-sdk_10}/share/dotnet";
    };
    systemPackages = with pkgs; [
      # Nix
      nixd
      nil
      nps
      # Terminal
      micro
      wget
      tree
      fastfetch
      microfetch
      pciutils
      unzip
      # Development
      git
      pkg-config
      openssl
      unstable.clang-tools
      autoconf
      # Compilers & Languages
      unstable.gcc
      unstable.clang
      unstable.odin
      rustup
      python3
      dotnet-sdk_10
      dotnet-runtime_10
      dotnet-aspnetcore_10
      # Build systems
      gnumake
      unstable.xmake
      ninja
      cmake
      meson
      just
      # LSP
      ols
      just-lsp
      roslyn-ls
      # Compatibility
      wineWow64Packages.stable
      ffmpeg-full
    ];
  };
}
