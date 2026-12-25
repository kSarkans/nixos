# NixOS

This is my NixOS configuration.

## Setup

0. Backup the old sheit

```sh
sudo mv /etc/nixos /etc/nixos.bak
```

1. Clone the sheit

```sh
sudo git clone https://github.com/kSarkans/nixcfg.nixos.git /etc/nixos
```

2. Move `hardware-configuration.nix` to the `host/`.

```sh
sudo cp /etc/nixos.bak/hardware-configuration.nix /etc/nixos/host/hardware-configuration.nix
```

3. Configure host in `/etc/nixos/host/`

Add system state somewhere

```nix
# /etc/nixos/host/system.nix
{ ... }:
{ system.stateVersion = "26.11"; }
```

4. Add [channels](#channels) (yes). `nixos` is not necessary and depends on your taste.

```sh
sudo nix-channel --add <url> <name>
```

5. Profit!

## Le Example host

For faster configuration

```nix
# host/system.nix

{ config, pkgs, ... }:

{
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "<host-name>";
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure garbage collector
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # Configure graphics. Old NVIDIA example
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  time.timeZone = "Europe/Moscow";
  users.users."<username>".description = "Display Name";

  system.stateVersion = "26.05";
}
```

```nix
# host/desktop.nix

{ lib, ... }:

{
  imports = [
    ../desktop/dm/sddm-astro.nix
    ../desktop/cm/niri.nix
    ../desktop/sh/noctalia.nix
  ];
}
```

## Channels

I don't want to use flakes. 

name           | url
-------------- | -----------------------------------------
nixos          | https://channels.nixos.org/nixos-26.11
nixos-unstable | https://channels.nixos.org/nixos-unstable
