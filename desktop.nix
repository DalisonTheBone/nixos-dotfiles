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

  stylix.cursor = {
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
  };

  stylix.targets.fuzzel.colors.enable = true;

  # hyprpaper
  #services.hyprpaper.enable = true;

}