{ ... }: {
  boot = {
    initrd = {
      systemd.enable = true;
      verbose = false;
      kernelModules = [ "i915" ];
    };

    plymouth = {
      enable = true;
      theme = "spinner";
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