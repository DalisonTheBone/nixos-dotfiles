{ pkgs, ... }: {

  # hyprland and hyprlock
  programs.hyprland.enable = true;
  programs.hyprlock.enable = true; 

  services.getty.autologinUser = "dalaison";
  services.getty.autologinOnce = true;

  # stylix
  stylix.enable = true;
  stylix.image = ./homemgr/wallpapers/20241005_181156.jpg;
  stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/github-dark.yaml";
  stylix.targets.limine.image.enable = false;
  stylix.polarity = "dark";

  stylix.cursor = {
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
  };

  stylix.icons = {
    enable = true;
    package = pkgs.papirus-icon-theme;
    dark = "Papirus-Dark";
    light = "Papirus-Light";
  };

  # hyprpaper
  #services.hyprpaper.enable = true;

}