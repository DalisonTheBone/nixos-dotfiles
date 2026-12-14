{ pkgs, ... }: {
  environment.systemPackages = [
    pkgs.git
    pkgs.kitty
    pkgs.code
    pkgs.kdePackages.dolphin
    pkgs.hyprpaper
  ];

}