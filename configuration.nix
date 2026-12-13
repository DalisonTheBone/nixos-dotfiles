{ inputs, pkgs, ... }:

{
  imports = [
    inputs.disko.nixosModules.disko
    inputs.home-manager.nixosModules.default
    ./hardware/disko.nix
    ./hardware/hardware-configuration.nix
    ./users.nix
    ./networking.nix
    ./power.nix
    ./boot.nix
    ./apps.nix
    ./desktop.nix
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

  # shells
  programs.bash.enable = true;
  programs.fish.enable = true;
  users.users.dalaison.shell = pkgs.fish;
  # Audio
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # shell
  environment.shellAliases = {
    nrs = "sudo nixos-rebuild switch --flake /etc/nixos#vm";
  };

  # misc
  time.timeZone = "America/St_Johns";
  services.fstrim.enable = true;
  services.fwupd.enable = true;

  system.stateVersion = "26.11";

}