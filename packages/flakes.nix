{ pkgs, ... }:

let
  phoenix = builtins.getFlake
    "git+https://git.oriondev.fr/orion/phoenix?rev=0770a12d743ca0f291f5ab11f364e1a49e2485f8";
in
{
  environment.systemPackages = [
    phoenix.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
