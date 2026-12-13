{ config, pkgs, ... }: {
  home.username = "dalaison";
  home.homeDirectory = "/home/dalaison";

  home.stateVersion = "26.11";
  programs.home-manager.enable = true;

}