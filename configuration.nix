{ config, ... }:

{
  _module.args.unstable = import <nixos-unstable> {
    config = config.nixpkgs.config;
  };

  imports = [
    ./system
    ./packages
    ./host
  ];
}
