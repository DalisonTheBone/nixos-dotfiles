{ inputs, pkgs, ... }:

{
  imports = [
    inputs.disko.nixosModules.disko
    ./hardware/disko.nix
    ./hardware/hardware-configuration.nix
  ];
}