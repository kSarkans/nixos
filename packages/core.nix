{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  imports = [
    ./nix-ld.nix
  ];

  programs.zsh = {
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
  users.defaultUserShell = pkgs.zsh;

  services.gnome = {
    gnome-keyring.enable = true;
    gnome-online-accounts.enable = true;
  };

  services.flatpak.enable = true;
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.dconf.enable = true;

  environment.systemPackages = with pkgs; [
    nixd
    nil
    nps
    micro
    git
    wget
    tree
    fastfetch
    microfetch
    pciutils
    gcc
    clang
    clang-tools
    gnumake
    xmake
    cmake
    odin
    ols
    rustup
    python3
    wineWow64Packages.stable
    bazaar

    ffmpeg-full

    dotnet-sdk_10
    dotnet-runtime_10
    dotnet-aspnetcore_10
    roslyn-ls
  ];

  environment.sessionVariables = {
    DOTNET_ROOT = "${pkgs.dotnet-sdk_10}/share/dotnet";
    DOTNET_ROOT_X64 = "${pkgs.dotnet-sdk_10}/share/dotnet";
  };
}
