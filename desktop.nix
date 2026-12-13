{ pkgs, ... }: {
  programs.hyprland.enable = true;
  services.greetd.settings.initial_session = {
    command = "Hyprland";
    user = "dalaison";
  };
}