{ config, pkgs, ... }: {
  home.username = "dalaison";
  home.homeDirectory = "/home/dalaison";

  home.stateVersion = "26.11";
  programs.home-manager.enable = true;

  # sym links
  xdg.configFile."hypr".source = config.lib.file.mkOutOfStoreSymlink "/etc/nixos/homemgr/hypr";

  # auto start hyprland for fish
  programs.fish = {
    enable = true;
    loginShellInit = ''
      if test -z "$WAYLAND_DISPLAY"; and test (tty) = /dev/tty1
        exec start-hyprland
      end
    '';
  };

  stylix.targets.hyprland.enable = false;
  programs.fuzzel.enable = true;
  programs.kitty.enable = true;
  stylix.targets.fuzzel.colors.enable = true;
  stylix.opacity.terminal = 0.75;
  stylix.targets.kitty.enable = true;

  # start polkit
  services.hyprpolkitagent.enable = true;

  # services.hyprpaper.enable = true; # hyprpaper start hopefuly

}