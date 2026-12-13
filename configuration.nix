{ inputs, pkgs, ... }:

{
  imports = [
    inputs.disko.nixosModules.disko
    inputs.home-manager.nixosModules.default
    ./hardware/disko.nix
    ./hardware/hardware-configuration.nix
    ./users.nix
    ./networking.nix
    ./power.nix/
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

  # Home-manager setup
  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    users = {
      "dalaison" = import ./homemgr/main.nix;
    };
  };

}