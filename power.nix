{ pkgs, ... }: {

    # services
    environment.systemPackages = [
      #pkgs.tlp
      #pkgs.tlp-pd
    ];

    # battery
    services.upower.enable = true;

    services.power-profiles-daemon.enable = false;
    services.tlp = {
      enable = true;
      pd.enable = true;
      settings = {
        START_CHARGE_THRESH_BAT0=60;
        STOP_CHARGE_THRESH_BAT0=80;
      };
    };

    # misc
    services.thermald.enable = true;

}