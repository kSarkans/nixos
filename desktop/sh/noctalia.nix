{ pkgs, ... }:

{
  programs.noctalia = {
    enable = true;
    # recommendedServices.enable = true;
  };
  environment.systemPackages = with pkgs; [
    ddcutil
  ];
}

