{ config, pkgs, ... }: {
  home.username = "dalaison";
  home.homeDirectory = "/home/dalaison";

  home.stateVersion = "26.11";
  programs.home-manager.enable = true;

  programs.fish = {
    enable = true;
    loginShellInit = ''
      if test -z "$WAYLAND_DISPLAY"; and test (tty) = /dev/tty1
        exec start-hyprland
      end
    '';
  };

}