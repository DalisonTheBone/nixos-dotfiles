{ pkgs, ... }: {
  programs.hyprland.enable = true;
  services.getty.autologinUser = "dalaison";
  services.getty.autologinOnce = true;
}