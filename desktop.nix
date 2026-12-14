{ pkgs, ... }: {

  # hyprland and hyprlock
  programs.hyprland.enable = true;
  programs.hyprlock.enable = true; 

  services.getty.autologinUser = "dalaison";
  services.getty.autologinOnce = true;

  # stylix
  stylix.enable = true;
  stylix.image = ./homemgr/wallpapers/main.jpg;
  stylix.polarity = "dark";

  # hyprpaper
  #services.hyprpaper.enable = true;

}