{ lib, config, ... }: {
  boot = {
    initrd.kernelModules = [ "i915" ];

    plymouth = {
      enable = true;
    # theme = "spinner"; # had to comment out to hopefuly fix stylix
    };

    loader.limine.style = {
      wallpapers = lib.mkForce [ ];
      backdrop = lib.mkForce config.lib.stylix.colors.base00;
    };

    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "splash"
      "udev.log_priority=3"
      "rd.systemd.show_status=auto"
    ];

    loader.timeout = 1;
  };
}