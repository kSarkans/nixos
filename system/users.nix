{ ... }:

{
  environment.localBinInPath = true;
  users.users."ksarkans" = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };
}
