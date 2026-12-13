{ config, pkgs, ... }: {
  home.username = "dalaison";
  home.homeDirectory = "/home/dalaison";

  home.stateVersion = "26.5";
  programs.home-manager.enable = true;

}