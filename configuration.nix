{ inputs, pkgs, ... }:

{
  imports = [
    inputs.disko.nixosModules.disko
    ./hardware/disko.nix
    ./hardware/hardware-configuration.nix
    ./users.nix
    ./networking.nix
  ];

  # nix settings
  nix.settings.auto-optimise-store = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Bootloader
  boot.loader.limine = {
    enable = true;
    efiSupport = true;
  };

  # Firmware
  hardware.enableRedistributableFirmware = true;

}