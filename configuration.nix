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
  #services.pipewire.jack.enable = true;

  # shell
  environment.shellAliases = {
    nrs = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
  };

  # misc
  time.timeZone = "America/St_Johns";
  i18n.defaultLocale = "en_CA.UTF-8";
  services.fstrim.enable = true;
  services.fwupd.enable = true;

  ## nix
  system.stateVersion = "26.11";
  nixpkgs.config.allowUnfree = true;
  nix.gc = { automatic = true; dates = "weekly"; options = "--delete-older-than 7d"; };
  programs.nix-ld.enable = true;
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  ## apps & services
  security.polkit.enable = true;
  hardware.graphics.enable = true;
  services.flatpak.enable = true;
  programs.fuzzel.enable = true;

  ## VM
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  ## Mounting
  services.udisks2.enable = true;
  services.gvfs.enable = true;
  boot.supportedFilesystems = [ "ntfs" ];

  ## disk
  services.smartd = {
    enable = true;
    autodetect = true;
  };    


}